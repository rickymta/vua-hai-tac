package game.modules.activity.view.win.redPaperOtherInfo
{
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CurPaperComp extends UISprite
   {
      
      private var userHeadIcon:Icon;
      
      private var nameLb:Label;
      
      private var channelIcon:UISkin;
      
      private var blessingtxtLb:Label;
      
      private var timeTipsLb:Label;
      
      private var myPaperBtn:Button;
      
      private var getGoldLb:Label;
      
      private var grapComp:MyPaperUiBox;
      
      private var numCountLb:Label;
      
      private var noTxtLb:Label;
      
      private var iconBg:UISkin;
      
      private var getGoldTxt:Label;
      
      public function CurPaperComp()
      {
         super();
         this.iconBg = UIManager.getUISkin("RedUserIconBg");
         this.iconBg.x = -9;
         this.iconBg.y = -2;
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
         this.nameLb.x = 0;
         this.nameLb.y = 89;
         this.nameLb.width = 90;
         this.nameLb.autoSize = "center";
         addChild(this.nameLb);
         this.channelIcon = UIManager.getUISkin("gold");
         this.channelIcon.x = this.nameLb.x + 70;
         this.channelIcon.y = this.nameLb.y;
         this.blessingtxtLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.blessingtxtLb.x = -6;
         this.blessingtxtLb.y = 150;
         addChild(this.blessingtxtLb);
         this.getGoldLb = new Label("",TextFormatLib.goldBig_20px,null,false);
         this.getGoldLb.x = -40 - 30;
         this.getGoldLb.width = 100;
         this.getGoldLb.y = 120;
         addChild(this.getGoldLb);
         this.getGoldLb.autoSize = "right";
         this.getGoldTxt = new Label(Globalization.getString("redPaper.43"),TextFormatLib.gold_12px);
         this.getGoldTxt.y = this.getGoldLb.y + 6;
         this.getGoldTxt.x = 40;
         addChild(this.getGoldTxt);
         this.numCountLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.numCountLb.x = -65;
         this.numCountLb.y = 170;
         addChild(this.numCountLb);
         this.grapComp = new MyPaperUiBox();
         addChild(this.grapComp);
         this.grapComp.x = -95;
         this.grapComp.y = this.getGoldLb.y + 78 - 20;
         this.noTxtLb = new Label(Globalization.getString("redPaper.33"),TextFormatLib.format_0xFFED89_14px_bold);
         this.noTxtLb.x = this.numCountLb.x;
         this.noTxtLb.y = this.getGoldLb.y + 50;
         addChild(this.noTxtLb);
         this.noTxtLb.visible = false;
      }
      
      public function setMyWinData(param1:Object) : void
      {
         var picStr:String = null;
         var curObj:Object = null;
         var paperObj:Object = param1;
         picStr = XmlManager.heroTemplete.children().(@htid == paperObj.role).attribute("bigHeadImg");
         this.userHeadIcon.setData(UrlManager.getHeroCopyFace(picStr));
         this.grapComp.removeItem();
         curObj = paperObj.bonusInfo;
         this.nameLb.text = paperObj.uname;
         this.getGoldLb.text = "" + paperObj.receive_gold;
         this.blessingtxtLb.text = curObj.luckywords;
         this.numCountLb.text = StringUtil.substitute(Globalization.getString("redchat.2"),curObj.hasFetchCount,curObj.totalCount,curObj.hasFetchGold,curObj.totalGold);
         this.grapComp.initCompItem(curObj.record);
      }
   }
}

import flash.display.Sprite;
import game.manager.UIManager;
import game.manager.UrlManager;
import game.manager.XmlManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.container.Icon;
import mmo.ui.container.UIBox;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;
import mmo.ui.control.scrollPane.ScrollPane;
import util.Globalization;

class MyPaperUiBox extends UISprite
{
   
   private var comBg:UISkin;
   
   private var scrollPane:ScrollPane;
   
   public var shopBox:UIBox;
   
   private var MAX_NUM_SHOW:int = 1;
   
   public function MyPaperUiBox()
   {
      super();
      this.initComp();
   }
   
   private function initComp() : void
   {
      this.scrollPane = new ScrollPane(250,215);
      this.scrollPane.x = 5;
      this.scrollPane.y = 10;
      addChild(this.scrollPane);
      var _loc1_:Sprite = new Sprite();
      _loc1_.x = 20;
      _loc1_.y = 5;
      this.scrollPane.addToPane(_loc1_);
      this.shopBox = new UIBox();
      this.shopBox.rowSpace = 5;
      this.shopBox.lineSpace = 0;
      this.shopBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
      _loc1_.addChild(this.shopBox);
   }
   
   public function removeItem() : void
   {
      if(this.shopBox)
      {
         while(this.shopBox.numChildren)
         {
            this.shopBox.removeChildAt(0);
         }
      }
   }
   
   public function initCompItem(param1:Array) : void
   {
      var _loc4_:GrapWinItem = null;
      var _loc2_:Array = param1;
      var _loc3_:int = 0;
      while(_loc3_ < _loc2_.length)
      {
         _loc4_ = new GrapWinItem();
         _loc4_.updataGrapWinLb(_loc2_[_loc3_]);
         this.shopBox.addChild(_loc4_);
         this.shopBox.refresh();
         _loc3_++;
      }
   }
}

class GrapWinItem extends UISprite
{
   
   private var goldNum:Label;
   
   private var nameLb:Label;
   
   public var fuid:int;
   
   private var grapUserIcon:Icon;
   
   private var luckyIcon:UISkin;
   
   private var curBg:UISkin;
   
   public function GrapWinItem()
   {
      super();
      this.curBg = UIManager.getUISkin("text_bg_2");
      this.curBg.setSize(230,52);
      addChild(this.curBg);
      var _loc1_:UISkin = UIManager.getUISkin("black_bg3");
      _loc1_.setSize(50,50);
      addChild(_loc1_);
      _loc1_.x = 1;
      _loc1_.y = 1;
      this.luckyIcon = UIManager.getUISkin("RedLuckyIcon");
      this.luckyIcon.x = 23;
      this.luckyIcon.y = -5;
      this.luckyIcon.visible = false;
      this.grapUserIcon = new Icon();
      this.grapUserIcon.x = 1;
      this.grapUserIcon.x = 1;
      addChild(this.grapUserIcon);
      addChild(this.luckyIcon);
      this.nameLb = new Label("",TextFormatLib.format_0xffed89_12px);
      this.nameLb.x = 63;
      this.nameLb.y = 15;
      addChild(this.nameLb);
      this.goldNum = new Label("",TextFormatLib.format_0xffed89_12px);
      this.goldNum.x = this.nameLb.x + 105;
      this.goldNum.y = this.nameLb.y;
      addChild(this.goldNum);
   }
   
   public function updataGrapWinLb(param1:Object, param2:Boolean = false) : void
   {
      var picStr:String = null;
      var obj:Object = param1;
      var showName:Boolean = param2;
      picStr = XmlManager.heroTemplete.children().(@htid == obj.role).attribute("headId");
      this.grapUserIcon.setData(UrlManager.getHeroCopyFace(picStr));
      if(obj.king == 1)
      {
         this.luckyIcon.visible = true;
      }
      else
      {
         this.luckyIcon.visible = false;
      }
      this.nameLb.x = this.grapUserIcon.x + 60;
      this.goldNum.text = "" + obj.number + Globalization.getString("Gl.43");
      this.nameLb.text = obj.uname;
      this.goldNum.text = obj.number + Globalization.getString("Gl.43");
   }
}
