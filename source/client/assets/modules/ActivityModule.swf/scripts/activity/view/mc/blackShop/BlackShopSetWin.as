package activity.view.mc.blackShop
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import util.Globalization;
   
   public class BlackShopSetWin extends PopUpWindow
   {
      
      public static const NAME:String = "BlackShopSetWin";
      
      private var curbg:UISkin;
      
      private var confirmBtn:Button;
      
      private var cancelBtn:Button;
      
      private var tipsLb:Label;
      
      private var scrollPane:ScrollPane;
      
      private var selectBtn:CheckBox;
      
      private var isSelectB:Boolean;
      
      private var warningLb:Label;
      
      public function BlackShopSetWin()
      {
         super(375,315);
         this.setTitleImageData(UIManager.getUISkin("blackShopSetTitle").bitmapData,-25);
         this.initComp();
      }
      
      private function initComp() : void
      {
         var contentSp:Sprite = null;
         var str:String = null;
         var tf:TextFormat = null;
         var curstr:String = null;
         var tff:TextFormat = null;
         this.curbg = UIManager.getUISkin("group_bg");
         this.curbg.width = 375 - 25;
         this.curbg.height = 150;
         addChild(this.curbg);
         this.curbg.x = 10;
         this.curbg.y = 33;
         this.scrollPane = new ScrollPane(350,120);
         this.scrollPane.x = 5;
         this.scrollPane.y = 40;
         addChild(this.scrollPane);
         contentSp = new Sprite();
         contentSp.x = 0;
         contentSp.y = 0;
         this.scrollPane.addToPane(contentSp);
         str = XmlManager.worldBoatHelp.desc.attribute("str");
         tf = new TextFormat("Verdana",12,16772489);
         tf.leading = 5;
         this.tipsLb = new Label("",tf);
         this.tipsLb.htmlText = decodeURIComponent(str.replace(/\\n/g,"\n"));
         this.tipsLb.x = 20;
         this.tipsLb.y = 0;
         this.tipsLb.width = 315;
         this.tipsLb.multiline = true;
         this.tipsLb.wordWrap = true;
         contentSp.addChild(this.tipsLb);
         this.selectBtn = new CheckBox(Globalization.getString("blackShop.29"),TextFormatLib.format_0xFF0000_12px);
         this.selectBtn.x = 105;
         this.selectBtn.y = 195;
         addChild(this.selectBtn);
         this.selectBtn.addEventListener(ButtonEvent.Button_Update,this.selectHandler);
         curstr = XmlManager.blackShopXml.children().(@id == 1).attribute("description");
         tff = new TextFormat("Verdana",12,65280);
         this.warningLb = new Label("",tff);
         this.warningLb.htmlText = decodeURIComponent(curstr.replace(/\\n/g,"\n"));
         this.warningLb.width = 300;
         this.warningLb.x = 45;
         this.warningLb.y = 215;
         addChild(this.warningLb);
         this.confirmBtn = new Button(Globalization.getString("Gl.161"),null,70);
         this.confirmBtn.x = 105;
         this.confirmBtn.y = 265;
         addChild(this.confirmBtn);
         this.confirmBtn.addEventListener(MouseEvent.CLICK,this.confirmHandler);
         this.cancelBtn = new Button(Globalization.getString("Globalization.38"),null,70);
         this.cancelBtn.x = this.confirmBtn.x + 95;
         this.cancelBtn.y = this.confirmBtn.y;
         addChild(this.cancelBtn);
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.cancelHandler);
      }
      
      public function setCheckButton(param1:Boolean) : void
      {
         if(param1)
         {
            this.selectBtn.isCheck = true;
         }
         else
         {
            this.selectBtn.isCheck = false;
         }
      }
      
      private function cancelHandler(param1:MouseEvent) : void
      {
         PopUpCenter.removePopUp(BlackShopSetWin.NAME);
      }
      
      private function confirmHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_SET_BLACKSHOP_MC_SHOW,{"isOpen":this.selectBtn.isCheck});
         PopUpCenter.removePopUp(BlackShopSetWin.NAME);
      }
      
      private function selectHandler(param1:Event) : void
      {
         this.isSelectB = (param1.target as CheckBox).isCheck;
      }
      
      override public function get height() : Number
      {
         return 360;
      }
   }
}

