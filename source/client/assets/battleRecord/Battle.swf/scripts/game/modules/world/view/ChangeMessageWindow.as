package game.modules.world.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextArea;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ChangeMessageWindow extends PopUpWindow
   {
      
      private var btnOk:Button;
      
      private var btnCancel:Button;
      
      private var lbl:Label;
      
      private var lbl2:Label;
      
      private var txtContent:TextArea;
      
      public function ChangeMessageWindow()
      {
         super(291,215);
         this.title = Globalization.getString("Gl.105");
         this.init();
      }
      
      private function init() : void
      {
         this.btnOk = new Button(Globalization.queding,null,80);
         addChild(this.btnOk);
         this.btnCancel = new Button(Globalization.quxiao,null,80);
         addChild(this.btnCancel);
         this.lbl = new Label(Globalization.qingshuruliuyanneirong,TextFormatLib.format_0xFFED89_12px);
         addChild(this.lbl);
         this.lbl2 = new Label(Globalization.zishushangxian + 30,TextFormatLib.format_0xff0000_12px);
         addChild(this.lbl2);
         this.txtContent = new TextArea("",272,95,TextFormatLib.format_0xfff5ce_12px);
         this.txtContent.textBgSkin = UIManager.getUISkin("formation_bg");
         addChild(this.txtContent);
         this.txtContent.maxChars = 30;
         this.lbl.x = this.txtContent.x = 20;
         this.lbl.y = 41;
         this.lbl2.x = this.lbl.x + 180;
         this.lbl2.y = this.lbl.y;
         this.txtContent.y = this.lbl.y + 25;
         this.txtContent.x = 10;
         this.btnOk.y = 170;
         this.btnOk.x = 55;
         this.btnCancel.x = this.btnOk.x + 100;
         this.btnCancel.y = this.btnOk.y;
         this.btnOk.addEventListener(MouseEvent.CLICK,this.mouseClickOk);
         this.btnCancel.addEventListener(MouseEvent.CLICK,this.clickCancel);
      }
      
      private function clickCancel(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function mouseClickOk(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_USER_UPDATEMSG,this.txtContent.text);
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         this.txtContent.text = param1.toString();
      }
   }
}

