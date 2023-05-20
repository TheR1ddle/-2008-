#pragma once

// ActiveXCtrl.h : Declaration of the CActiveXCtrl ActiveX Control class.


// CActiveXCtrl : See ActiveXCtrl.cpp for implementation.

class CActiveXCtrl : public COleControl
{
	DECLARE_DYNCREATE(CActiveXCtrl)

// Constructor
public:
	CActiveXCtrl();

// Overrides
public:
	virtual void OnDraw(CDC* pdc, const CRect& rcBounds, const CRect& rcInvalid);
	virtual BOOL PreCreateWindow(CREATESTRUCT& cs);
	virtual void DoPropExchange(CPropExchange* pPX);
	virtual void OnResetState();
	virtual DWORD GetControlFlags();

// Implementation
protected:
	~CActiveXCtrl();

	DECLARE_OLECREATE_EX(CActiveXCtrl)    // Class factory and guid
	DECLARE_OLETYPELIB(CActiveXCtrl)      // GetTypeInfo
	DECLARE_PROPPAGEIDS(CActiveXCtrl)     // Property page IDs
	DECLARE_OLECTLTYPE(CActiveXCtrl)		// Type name and misc status

	// Subclassed control support
	BOOL IsSubclassedControl();
	LRESULT OnOcmCommand(WPARAM wParam, LPARAM lParam);

// Message maps
	DECLARE_MESSAGE_MAP()

// Dispatch maps
	DECLARE_DISPATCH_MAP()

	afx_msg void AboutBox();

// Event maps
	DECLARE_EVENT_MAP()

// Dispatch and event IDs
public:
	enum {
	};
};

