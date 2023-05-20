// ActiveXPropPage.cpp : Implementation of the CActiveXPropPage property page class.

#include "stdafx.h"
#include "ActiveX.h"
#include "ActiveXPropPage.h"

#ifdef _DEBUG
#define new DEBUG_NEW
#endif


IMPLEMENT_DYNCREATE(CActiveXPropPage, COlePropertyPage)



// Message map

BEGIN_MESSAGE_MAP(CActiveXPropPage, COlePropertyPage)
END_MESSAGE_MAP()



// Initialize class factory and guid

IMPLEMENT_OLECREATE_EX(CActiveXPropPage, "ACTIVEX.ActiveXPropPage.1",
	0x6e19f42a, 0x211f, 0x43c5, 0xb9, 0x33, 0xb5, 0x1, 0xb0, 0xc8, 0xa, 0x59)



// CActiveXPropPage::CActiveXPropPageFactory::UpdateRegistry -
// Adds or removes system registry entries for CActiveXPropPage

BOOL CActiveXPropPage::CActiveXPropPageFactory::UpdateRegistry(BOOL bRegister)
{
	if (bRegister)
		return AfxOleRegisterPropertyPageClass(AfxGetInstanceHandle(),
			m_clsid, IDS_ACTIVEX_PPG);
	else
		return AfxOleUnregisterClass(m_clsid, NULL);
}



// CActiveXPropPage::CActiveXPropPage - Constructor

CActiveXPropPage::CActiveXPropPage() :
	COlePropertyPage(IDD, IDS_ACTIVEX_PPG_CAPTION)
{
}



// CActiveXPropPage::DoDataExchange - Moves data between page and properties

void CActiveXPropPage::DoDataExchange(CDataExchange* pDX)
{
	DDP_PostProcessing(pDX);
}



// CActiveXPropPage message handlers
