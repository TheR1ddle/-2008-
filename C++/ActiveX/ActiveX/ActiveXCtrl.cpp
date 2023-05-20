// ActiveXCtrl.cpp : Implementation of the CActiveXCtrl ActiveX Control class.

#include "stdafx.h"
#include "ActiveX.h"
#include "ActiveXCtrl.h"
#include "ActiveXPropPage.h"


#ifdef _DEBUG
#define new DEBUG_NEW
#endif


IMPLEMENT_DYNCREATE(CActiveXCtrl, COleControl)



// Message map

BEGIN_MESSAGE_MAP(CActiveXCtrl, COleControl)
	ON_MESSAGE(OCM_COMMAND, &CActiveXCtrl::OnOcmCommand)
	ON_OLEVERB(AFX_IDS_VERB_PROPERTIES, OnProperties)
END_MESSAGE_MAP()



// Dispatch map

BEGIN_DISPATCH_MAP(CActiveXCtrl, COleControl)
	DISP_FUNCTION_ID(CActiveXCtrl, "AboutBox", DISPID_ABOUTBOX, AboutBox, VT_EMPTY, VTS_NONE)
END_DISPATCH_MAP()



// Event map

BEGIN_EVENT_MAP(CActiveXCtrl, COleControl)
END_EVENT_MAP()



// Property pages

// TODO: Add more property pages as needed.  Remember to increase the count!
BEGIN_PROPPAGEIDS(CActiveXCtrl, 1)
	PROPPAGEID(CActiveXPropPage::guid)
END_PROPPAGEIDS(CActiveXCtrl)



// Initialize class factory and guid

IMPLEMENT_OLECREATE_EX(CActiveXCtrl, "ACTIVEX.ActiveXCtrl.1",
	0xef462492, 0x1ae8, 0x430e, 0xa9, 0xec, 0x45, 0xfe, 0xc3, 0xeb, 0xff, 0x2c)



// Type library ID and version

IMPLEMENT_OLETYPELIB(CActiveXCtrl, _tlid, _wVerMajor, _wVerMinor)



// Interface IDs

const IID BASED_CODE IID_DActiveX =
		{ 0xBC3E0DE6, 0x1602, 0x44A5, { 0xA3, 0x10, 0x9E, 0x75, 0x7E, 0x35, 0xBC, 0xFA } };
const IID BASED_CODE IID_DActiveXEvents =
		{ 0x24335C4, 0x763A, 0x468A, { 0xAB, 0x12, 0x46, 0x4D, 0xB3, 0x6C, 0xB4, 0xDA } };



// Control type information

static const DWORD BASED_CODE _dwActiveXOleMisc =
	OLEMISC_ACTIVATEWHENVISIBLE |
	OLEMISC_SETCLIENTSITEFIRST |
	OLEMISC_INSIDEOUT |
	OLEMISC_CANTLINKINSIDE |
	OLEMISC_RECOMPOSEONRESIZE;

IMPLEMENT_OLECTLTYPE(CActiveXCtrl, IDS_ACTIVEX, _dwActiveXOleMisc)



// CActiveXCtrl::CActiveXCtrlFactory::UpdateRegistry -
// Adds or removes system registry entries for CActiveXCtrl

BOOL CActiveXCtrl::CActiveXCtrlFactory::UpdateRegistry(BOOL bRegister)
{
	// TODO: Verify that your control follows apartment-model threading rules.
	// Refer to MFC TechNote 64 for more information.
	// If your control does not conform to the apartment-model rules, then
	// you must modify the code below, changing the 6th parameter from
	// afxRegApartmentThreading to 0.

	if (bRegister)
		return AfxOleRegisterControlClass(
			AfxGetInstanceHandle(),
			m_clsid,
			m_lpszProgID,
			IDS_ACTIVEX,
			IDB_ACTIVEX,
			afxRegApartmentThreading,
			_dwActiveXOleMisc,
			_tlid,
			_wVerMajor,
			_wVerMinor);
	else
		return AfxOleUnregisterClass(m_clsid, m_lpszProgID);
}



// CActiveXCtrl::CActiveXCtrl - Constructor

CActiveXCtrl::CActiveXCtrl()
{
	InitializeIIDs(&IID_DActiveX, &IID_DActiveXEvents);
	// TODO: Initialize your control's instance data here.
}



// CActiveXCtrl::~CActiveXCtrl - Destructor

CActiveXCtrl::~CActiveXCtrl()
{
	// TODO: Cleanup your control's instance data here.
}



// CActiveXCtrl::OnDraw - Drawing function

void CActiveXCtrl::OnDraw(
			CDC* pdc, const CRect& rcBounds, const CRect& rcInvalid)
{
	if (!pdc)
		return;

	DoSuperclassPaint(pdc, rcBounds);

	if (!IsOptimizedDraw())
	{
		// The container does not support optimized drawing.

		// TODO: if you selected any GDI objects into the device context *pdc,
		//		restore the previously-selected objects here.
	}
}



// CActiveXCtrl::DoPropExchange - Persistence support

void CActiveXCtrl::DoPropExchange(CPropExchange* pPX)
{
	ExchangeVersion(pPX, MAKELONG(_wVerMinor, _wVerMajor));
	COleControl::DoPropExchange(pPX);

	// TODO: Call PX_ functions for each persistent custom property.
}



// CActiveXCtrl::GetControlFlags -
// Flags to customize MFC's implementation of ActiveX controls.
//
DWORD CActiveXCtrl::GetControlFlags()
{
	DWORD dwFlags = COleControl::GetControlFlags();


	// The control can optimize its OnDraw method, by not restoring
	// the original GDI objects in the device context.
	dwFlags |= canOptimizeDraw;
	return dwFlags;
}



// CActiveXCtrl::OnResetState - Reset control to default state

void CActiveXCtrl::OnResetState()
{
	COleControl::OnResetState();  // Resets defaults found in DoPropExchange

	// TODO: Reset any other control state here.
}



// CActiveXCtrl::AboutBox - Display an "About" box to the user

void CActiveXCtrl::AboutBox()
{
	CDialog dlgAbout(IDD_ABOUTBOX_ACTIVEX);
	dlgAbout.DoModal();
}



// CActiveXCtrl::PreCreateWindow - Modify parameters for CreateWindowEx

BOOL CActiveXCtrl::PreCreateWindow(CREATESTRUCT& cs)
{
	cs.lpszClass = _T("STATIC");
	return COleControl::PreCreateWindow(cs);
}



// CActiveXCtrl::IsSubclassedControl - This is a subclassed control

BOOL CActiveXCtrl::IsSubclassedControl()
{
	return TRUE;
}



// CActiveXCtrl::OnOcmCommand - Handle command messages

LRESULT CActiveXCtrl::OnOcmCommand(WPARAM wParam, LPARAM lParam)
{
#ifdef _WIN32
	WORD wNotifyCode = HIWORD(wParam);
#else
	WORD wNotifyCode = HIWORD(lParam);
#endif

	// TODO: Switch on wNotifyCode here.

	return 0;
}



// CActiveXCtrl message handlers
