//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop

#include "Unit1.h"
//---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma resource "*.dfm"
TForm1 *Form1;
//---------------------------------------------------------------------------
__fastcall TForm1::TForm1(TComponent* Owner)
        : TForm(Owner)
{
}
//---------------------------------------------------------------------------

void __fastcall TForm1::FormActivate(TObject *Sender)
{
 for (unsigned char j=0; j!=255; ++j)
 {
  Form1->AlphaBlendValue=j;
  Application->ProcessMessages();
 }
 }
//---------------------------------------------------------------------------
                                                                       
void __fastcall TForm1::FormClose(TObject *Sender, TCloseAction &Action)
{
 for (unsigned char i=255; i!=0; --i)
 {
  Form1->AlphaBlendValue=i;
  Application->ProcessMessages();
 }
}
//---------------------------------------------------------------------------
