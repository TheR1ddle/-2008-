#pragma once

// ActiveXPropPage.h : Declaration of the CActiveXPropPage property page class.


// CActiveXPropPage : See ActiveXPropPage.cpp for implementation.

class CActiveXPropPage : public COlePropertyPage
{
	DECLARE_DYNCREATE(CActiveXPropPage)
	DECLARE_OLECREATE_EX(CActiveXPropPage)

// Constructor
public:
	CActiveXPropPage();

// Dialog Data
	enum { IDD = IDD_PROPPAGE_ACTIVEX };

// Implementation
protected:
	virtual void DoDataExchange(CDataExchange* pDX);    // DDX/DDV support

// Message maps
protected:
	DECLARE_MESSAGE_MAP()
};

