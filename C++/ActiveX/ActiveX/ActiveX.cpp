// ActiveX.cpp : Implementation of CActiveXApp and DLL registration.

#include "stdafx.h"
#include "ActiveX.h"

#ifdef _DEBUG
#define new DEBUG_NEW
#endif


CActiveXApp theApp;

const GUID CDECL BASED_CODE _tlid =
		{ 0x3B1D432E, 0x198C, 0x4559, { 0x82, 0xBD, 0xC6, 0x40, 0xC0, 0xB0, 0x3A, 0x7B } };
const WORD _wVerMajor = 1;
const WORD _wVerMinor = 0;



// CActiveXApp::InitInstance - DLL initialization

BOOL CActiveXApp::InitInstance()
{
	BOOL bInit = COleControlModule::InitInstance();

	if (bInit)
	{
		// TODO: Add your own module initialization code here.
	}

	return bInit;
}



// CActiveXApp::ExitInstance - DLL termination

int CActiveXApp::ExitInstance()
{
	// TODO: Add your own module termination code here.

	return COleControlModule::ExitInstance();
}



// DllRegisterServer - Adds entries to the system registry

STDAPI DllRegisterServer(void)
{
	AFX_MANAGE_STATE(_afxModuleAddrThis);

	if (!AfxOleRegisterTypeLib(AfxGetInstanceHandle(), _tlid))
		return ResultFromScode(SELFREG_E_TYPELIB);

	if (!COleObjectFactoryEx::UpdateRegistryAll(TRUE))
		return ResultFromScode(SELFREG_E_CLASS);

	return NOERROR;
}



// DllUnregisterServer - Removes entries from the system registry

STDAPI DllUnregisterServer(void)
{
	AFX_MANAGE_STATE(_afxModuleAddrThis);

	if (!AfxOleUnregisterTypeLib(_tlid, _wVerMajor, _wVerMinor))
		return ResultFromScode(SELFREG_E_TYPELIB);

	if (!COleObjectFactoryEx::UpdateRegistryAll(FALSE))
		return ResultFromScode(SELFREG_E_CLASS);

	return NOERROR;
}
