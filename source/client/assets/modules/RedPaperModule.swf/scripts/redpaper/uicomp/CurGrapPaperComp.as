package redpaper.uicomp
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CurGrapPaperComp extends UISprite
   {
      
      private var userHeadIcon:Icon;
      
      private var nameLb:Label;
      
      private var channelIcon:UISkin;
      
      private var blessingtxtLb:Label;
      
      private var timeTipsLb:Label;
      
      private var myPaperBtn:Button;
      
      private var getGoldLb:Label;
      
      public var grapComp:MyPaperUiBox;
      
      private var numCountLb:Label;
      
      private var noTxtLb:Label;
      
      private var iconBg:UISkin;
      
      private var getGoldTxt:Label;
      
      public var againSendTxt:Label;
      
      public function CurGrapPaperComp()
      {
         super();
         this.iconBg = UIManager.getUISkin("RedUserIconBg");
         this.iconBg.x = -75;
         addChild(this.iconBg);
         var _loc1_:UISkin = UIManager.getUISkin("black_bg2");
         _loc1_.setSize(72,72);
         _loc1_.x = this.iconBg.x + 19;
         _loc1_.y = this.iconBg.y + 19;
         addChild(_loc1_);
         this.userHeadIcon = new Icon();
         this.userHeadIcon.x = this.iconBg.x + 20;
         this.userHeadIcon.y = this.iconBg.y + 20;
         addChild(this.userHeadIcon);
         this.nameLb = new Label("",TextFormatLib.format_0xFFED89_12px_center);
         this.nameLb.x = this.iconBg.x + 15;
         this.nameLb.y = this.iconBg.y + 89;
         this.nameLb.width = 90;
         this.nameLb.autoSize = "center";
         addChild(this.nameLb);
         this.channelIcon = UIManager.getUISkin("gold");
         this.channelIcon.x = this.nameLb.x + 70;
         this.channelIcon.y = this.nameLb.y;
         this.blessingtxtLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.blessingtxtLb.x = -5;
         this.blessingtxtLb.y = 154;
         addChild(this.blessingtxtLb);
         this.getGoldLb = new Label("",TextFormatLib.goldBig_24px,null,false);
         this.getGoldLb.x = 45;
         this.getGoldLb.width = 100;
         this.getGoldLb.y = 65;
         addChild(this.getGoldLb);
         this.getGoldLb.autoSize = "left";
         this.getGoldTxt = new Label("",TextFormatLib.gold_12px);
         this.getGoldTxt.x = 45;
         this.getGoldTxt.y = 40;
         addChild(this.getGoldTxt);
         this.numCountLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.numCountLb.x = -65;
         this.numCountLb.y = 162;
         addChild(this.numCountLb);
         this.againSendTxt = new Label(Globalization.getString("redPaper.34"),TextFormatLib.format_0xffed89_12px);
         this.againSendTxt.width = 210;
         this.againSendTxt.wordWrap = true;
         this.againSendTxt.x = -63;
         this.againSendTxt.y = 125;
         this.againSendTxt.visible = false;
         addChild(this.againSendTxt);
         this.grapComp = new MyPaperUiBox();
         addChild(this.grapComp);
         this.grapComp.x = -90;
         this.grapComp.y = 115;
         this.noTxtLb = new Label(Globalization.getString("redPaper.33"),TextFormatLib.format_0xFFED89_14px_bold);
         this.noTxtLb.x = this.numCountLb.x + 75;
         this.noTxtLb.y = this.getGoldLb.y + 110 + 15;
         addChild(this.noTxtLb);
         this.noTxtLb.visible = false;
      }
      
      public function setMyWinData(param1:Object, param2:int) : void
      {
         var picStr:String = null;
         var curObj:Object = null;
         var paperObj:Object = param1;
         var curIndex:int = param2;
         picStr = XmlManager.heroTemplete.children().(@htid == paperObj.role).attribute("bigHeadImg");
         this.userHeadIcon.setData(UrlManager.getHeroCopyFace(picStr));
         curObj = paperObj.bonusInfo;
         this.grapComp.removeItem();
         if(curIndex == 1)
         {
            this.blessingVisible(false);
            this.nameLb.text = MainData.getInstance().userData.uname;
            this.getGoldLb.text = "" + paperObj.receive_gold;
            this.getGoldTxt.text = Globalization.getString("redPaper.35");
            if(int(paperObj.receive_gold) != 0)
            {
               this.setNotxtVisible(true);
               this.grapComp.initMyGetPaperItem(curObj);
            }
            else
            {
               this.setNotxtVisible(false);
            }
         }
         else if(curIndex == 2)
         {
            this.setNotxtVisible(true);
            this.getGoldLb.text = "" + paperObj.send_gold;
            this.getGoldTxt.text = Globalization.getString("redPaper.36");
            this.blessingVisible(false);
            if(curObj.length == 0)
            {
               this.setNotxtVisible(false);
            }
            this.grapComp.initMySendItem(curObj);
         }
      }
      
      private function setNotxtVisible(param1:Boolean) : void
      {
         this.grapComp.visible = param1;
         this.noTxtLb.visible = !param1;
      }
      
      private function blessingVisible(param1:Boolean) : void
      {
         this.blessingtxtLb.visible = param1;
         this.numCountLb.visible = param1;
      }
   }
}

