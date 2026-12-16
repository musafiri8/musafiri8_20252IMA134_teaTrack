import streamlit as st
import oracledb
import pandas as pd
from datetime import date

st.set_page_config(page_title='teaTrack Clerk App', page_icon='', layout='wide')

DB_USER = 'teatrack_user'
DB_PASS = 'TeaTrack_User_2026'
DB_DSN  = 'localhost:1521/AR_PDB_20252IMA134'

@st.cache_resource
def get_conn():
    return oracledb.connect(user=DB_USER, password=DB_PASS, dsn=DB_DSN)

def query_df(sql, params=None):
    with get_conn().cursor() as cur:
        cur.execute(sql, params or {})
        cols = [d[0] for d in cur.description]
        return pd.DataFrame(cur.fetchall(), columns=cols)

st.title(' teaTrack  Rwanda Tea Cooperative Clerk App')
st.caption('Live connection to Oracle PDB: AR_PDB_20252IMA134')

tab1, tab2, tab3 = st.tabs([' Record Delivery', ' Payments', ' Quick Dashboard'])

# ---------- TAB 1: Record Delivery (calls PL/SQL procedure) ----------
with tab1:
    st.subheader('Record a new green leaf delivery')
    st.info('This form calls the PL/SQL procedure record_delivery, which validates weight/date/grade and writes to AUDIT_LOG via triggers.')

    with st.form('delivery_form'):
        col1, col2 = st.columns(2)
        with col1:
            delivery_id = st.text_input('Delivery ID (e.g., D9999)', value='')
            farmer_id   = st.selectbox('Farmer', [f'F{i:03d}' for i in range(1, 51)])
            shed_id     = st.selectbox('Shed', [f'S{i:02d}' for i in range(1, 6)])
        with col2:
            delivery_date = st.date_input('Delivery Date', value=date.today())
            weight_kg = st.number_input('Weight (kg)', min_value=1.0, max_value=200.0, value=30.0, step=0.5)
            grade = st.selectbox('Quality Grade', ['A', 'B', 'C'])

        submitted = st.form_submit_button('Record Delivery')

        if submitted:
            if not delivery_id.strip():
                st.error('Delivery ID is required.')
            else:
                try:
                    with get_conn().cursor() as cur:
                        cur.callproc('record_delivery', [
                            delivery_id, farmer_id, shed_id,
                            delivery_date, weight_kg, grade
                        ])
                    st.success(f' Delivery {delivery_id} recorded for {farmer_id}  {weight_kg} kg, Grade {grade}')
                    # show calculated amount from PL/SQL function
                    with get_conn().cursor() as cur:
                        cur.execute('SELECT fn_quality_adjust(:w, :g) FROM dual', w=weight_kg, g=grade)
                        amt = cur.fetchone()[0]
                    st.metric('Quality-adjusted amount (RWF)', f'{amt:,.2f}')
                except Exception as e:
                    st.error(f' Database rejected the delivery: {e}')

# ---------- TAB 2: Payments ----------
with tab2:
    st.subheader('Payment batch B001  Farmer payments')
    try:
        df_pay = query_df('''
            SELECT p.payment_id, p.farmer_id, f.shed_id, p.gross_amount, p.deductions, p.net_amount
            FROM PAYMENT p JOIN FARMER f ON f.farmer_id = p.farmer_id
            WHERE p.batch_id = 'B001'
            ORDER BY p.farmer_id
        ''')
        st.dataframe(df_pay, use_container_width=True)
        total_net = df_pay['NET_AMOUNT'].sum() if not df_pay.empty else 0
        st.metric('Total net payable (RWF)', f'{total_net:,.2f}')

        # Query farmer balance via PL/SQL function
        st.divider()
        st.subheader('Check a farmer balance')
        farmer_sel = st.selectbox('Select farmer', df_pay['FARMER_ID'].tolist() if not df_pay.empty else [])
        if farmer_sel:
            with get_conn().cursor() as cur:
                cur.execute('SELECT fn_farmer_balance(:f) FROM dual', f=farmer_sel)
                bal = cur.fetchone()[0]
            st.metric(f'Farmer {farmer_sel} balance (RWF)', f'{bal:,.2f}')
    except Exception as e:
        st.error(f'Error loading payments: {e}')

# ---------- TAB 3: Quick Dashboard ----------
with tab3:
    st.subheader('Deliveries summary')
    try:
        col1, col2, col3 = st.columns(3)
        with get_conn().cursor() as cur:
            cur.execute('SELECT COUNT(*), NVL(SUM(weight_kg),0) FROM DELIVERY')
            cnt, total_kg = cur.fetchone()
            cur.execute('SELECT COUNT(*) FROM PAYMENT')
            pay_cnt = cur.fetchone()[0]
            cur.execute('SELECT COUNT(*) FROM AUDIT_LOG')
            audit_cnt = cur.fetchone()[0]

        col1.metric('Total deliveries', f'{cnt:,}')
        col2.metric('Total kg delivered', f'{total_kg:,.1f}')
        col3.metric('Payment lines', f'{pay_cnt:,}')

        st.divider()
        st.subheader('Deliveries by grade')
        df_grade = query_df('''
            SELECT grade, COUNT(*) AS deliveries, ROUND(SUM(weight_kg),1) AS total_kg
            FROM DELIVERY GROUP BY grade ORDER BY grade
        ''')
        st.bar_chart(df_grade.set_index('GRADE')['TOTAL_KG'])
        st.dataframe(df_grade, use_container_width=True)

        st.subheader('Recent audit log entries')
        df_audit = query_df('''
            SELECT audit_id, table_name, action, user_name, TO_CHAR(action_time,'YYYY-MM-DD HH24:MI:SS') AS action_time
            FROM AUDIT_LOG ORDER BY audit_id DESC FETCH FIRST 10 ROWS ONLY
        ''')
        st.dataframe(df_audit, use_container_width=True)
    except Exception as e:
        st.error(f'Error loading dashboard: {e}')
