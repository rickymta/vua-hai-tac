package activity.view.mc.blackShop
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BlackShopOpenVipWin extends PopUpWindow
   {
      
      public static const NAME:String = "BlackShopOpenVipWin";
      
      private var curBg:UISkin;
      
      private var lowOpenVipBtn:Button;
      
      private var highOpenVipBtn:Button;
      
      private var threeLb:Label;
      
      private var sixLb:Label;
      
      private var highLv:int;
      
      private var highCost:int;
      
      private var lowLv:int;
      
      private var lowCost:int;
      
      public function BlackShopOpenVipWin()
      {
         super(505,160);
         this.setTitleImageData(UIManager.getUISkin("blackShopOpenVipTitle").bitmapData,-25);
         this.initComp();
      }
      
      private function initComp() : void
      {
         var cur2Bg:UISkin;
         var str:String = null;
         var str1:String = null;
         var curValue:int = 0;
         var cur1Bg:UISkin = UIManager.getUISkin("black_bg3");
         cur1Bg.x = 10;
         cur1Bg.y = 40;
         cur1Bg.width = 240;
         cur1Bg.height = 75;
         addChild(cur1Bg);
         cur2Bg = UIManager.getUISkin("black_bg3");
         cur2Bg.y = 40;
         cur2Bg.width = 240;
         cur2Bg.height = 75;
         cur2Bg.x = 260;
         addChild(cur2Bg);
         this.highLv = int(XmlManager.blackShopXml.children().(@id == 1).attribute("permanent_vip_need"));
         this.highCost = int(XmlManager.blackShopXml.children().(@id == 1).attribute("permanent_cost"));
         this.lowLv = int(XmlManager.blackShopXml.children().(@id == 2).attribute("permanent_vip_need"));
         this.lowCost = int(XmlManager.blackShopXml.children().(@id == 2).attribute("permanent_cost"));
         str = StringUtil.substitute(Globalization.getString("blackShop.3"),this.highLv,this.highCost);
         this.threeLb = new Label("",TextFormatLib.format_0xffffff_14px);
         this.threeLb.htmlText = str;
         this.threeLb.width = 215;
         this.threeLb.wordWrap = true;
         this.threeLb.x = 25;
         this.threeLb.y = cur1Bg.y + 20;
         addChild(this.threeLb);
         str1 = StringUtil.substitute(Globalization.getString("blackShop.4"),this.lowLv,this.lowCost);
         this.sixLb = new Label("",TextFormatLib.format_0xffffff_14px);
         this.sixLb.htmlText = str1;
         this.sixLb.width = 215;
         this.sixLb.wordWrap = true;
         this.sixLb.x = 260 + 15;
         this.sixLb.y = cur2Bg.y + 20;
         addChild(this.sixLb);
         this.highOpenVipBtn = new Button(Globalization.getString("blackShop.28"),null,85);
         this.highOpenVipBtn.x = 75;
         this.highOpenVipBtn.y = cur1Bg.y + 75;
         addChild(this.highOpenVipBtn);
         this.highOpenVipBtn.addEventListener(MouseEvent.CLICK,this.highHandler);
         this.lowOpenVipBtn = new Button(Globalization.getString("blackShop.28"),null,85);
         this.lowOpenVipBtn.x = 345;
         this.lowOpenVipBtn.y = this.highOpenVipBtn.y;
         addChild(this.lowOpenVipBtn);
         this.lowOpenVipBtn.addEventListener(MouseEvent.CLICK,this.lowHandler);
         curValue = int(MainData.getInstance().userData.openBlackShopId);
         if(curValue != 0)
         {
            if(curValue == 1)
            {
               this.highOpenVipBtn.text = Globalization.getString("blackShop.35");
               this.highOpenVipBtn.enabled = false;
            }
            else if(curValue == 2)
            {
               this.lowOpenVipBtn.text = Globalization.getString("blackShop.35");
               this.lowOpenVipBtn.enabled = false;
            }
            else
            {
               this.lowOpenVipBtn.text = Globalization.getString("blackShop.35");
               this.lowOpenVipBtn.enabled = false;
               this.highOpenVipBtn.text = Globalization.getString("blackShop.35");
               this.highOpenVipBtn.enabled = false;
            }
         }
      }
      
      private function lowHandler(param1:MouseEvent) : void
      {
         var str:String;
         var curLvStr:String = null;
         var e:MouseEvent = param1;
         if(MainData.getInstance().userData.gold_num < this.lowCost)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.25"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(MainData.getInstance().userData.vip < this.lowLv)
         {
            curLvStr = StringUtil.substitute(Globalization.getString("groupwar.47"),this.lowLv);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":curLvStr,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         str = StringUtil.substitute(Globalization.getString("blackShop.20"),this.lowCost);
         PopUpCenter.confirmWin2(str,function okFun():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_OPEN_BLACK_SHOPVIP,{
               "cost":lowCost,
               "type":2
            });
            PopUpCenter.removePopUp(BlackShopOpenVipWin.NAME);
         },null,Globalization.getString("Gl.161"),Globalization.getString("Globalization.38"),true);
      }
      
      private function highHandler(param1:MouseEvent) : void
      {
         var str:String;
         var curLvStr:String = null;
         var e:MouseEvent = param1;
         if(MainData.getInstance().userData.gold_num < this.highCost)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.25"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(MainData.getInstance().userData.vip < this.highLv)
         {
            curLvStr = StringUtil.substitute(Globalization.getString("groupwar.47"),this.highLv);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":curLvStr,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         str = StringUtil.substitute(Globalization.getString("blackShop.20"),this.highCost);
         PopUpCenter.confirmWin2(str,function okFun():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_OPEN_BLACK_SHOPVIP,{
               "cost":highCost,
               "type":1
            });
            PopUpCenter.removePopUp(BlackShopOpenVipWin.NAME);
         },null,Globalization.getString("Gl.161"),Globalization.getString("Globalization.38"),true);
      }
   }
}

