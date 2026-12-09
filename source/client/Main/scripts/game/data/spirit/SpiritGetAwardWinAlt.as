package game.data.spirit
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SpiritGetAwardWinAlt extends PopUpWindow
   {
      
      public static const NAME:String = "SpiritGetAwardWinAlt";
      
      private var mView:MysteryViewSp;
      
      public var spiritId:String;
      
      private var tipsLab:Label;
      
      private var awardArr:Array = [];
      
      private var getAwardBtn:Button;
      
      private var upLb:Label;
      
      private var midLb:Label;
      
      private var downLb:Label;
      
      private var nosk:UISkin;
      
      public function SpiritGetAwardWinAlt(param1:Array)
      {
         super(450 - 185 + 102,330 - 36 + 65);
         this.setTitleImageData(UIManager.getUISkin("spiritAwardTitle").bitmapData,-10);
         this.awardArr = param1;
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.width = 425 - 185 + 102;
         _loc2_.height = 245 + 65;
         _loc2_.y = 45 - 10;
         _loc2_.x = 12;
         addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("text_bg_10");
         _loc2_.setSize(300,184);
         _loc2_.x = 32;
         _loc2_.y = 62;
         addChild(_loc2_);
         this.tipsLab = new Label(Globalization.getString("spirit.16"),TextFormatLib.gold_12px);
         this.tipsLab.x = 25;
         this.tipsLab.y = 41;
         addChild(this.tipsLab);
         this.getAwardBtn = new Button(Globalization.getString("Gl.77"),TextFormatLib.format_0xffed89_12px,80,UIManager.getMultiUISkin("button_big"));
         this.getAwardBtn.setTextOffset(0,-2);
         this.getAwardBtn.x = 95 + 47;
         this.getAwardBtn.y = 245 + 65;
         addChild(this.getAwardBtn);
         this.getAwardBtn.addEventListener(MouseEvent.CLICK,this.getAwardHandler);
         if(this.awardArr.length != 0)
         {
            this.mView = new MysteryViewSp(this.awardArr);
            this.mView.x = 22;
            this.mView.y = -4;
            addChild(this.mView);
            this.getAwardBtn.enabled = true;
         }
         else
         {
            this.nosk = UIManager.getUISkin("spiritAwardNothingTip");
            this.nosk.x = 100;
            this.nosk.y = 120;
            addChild(this.nosk);
            this.getAwardBtn.enabled = false;
         }
         this.upLb = new Label(Globalization.getString("spirit.12"),TextFormatLib.format_0xffed89_12px);
         this.upLb.x = 33;
         this.upLb.y = 250;
         addChild(this.upLb);
         this.midLb = new Label(Globalization.getString("spirit.13"),TextFormatLib.format_0xffed89_12px);
         this.midLb.x = 21;
         this.midLb.y = this.upLb.y + 20;
         addChild(this.midLb);
         this.downLb = new Label(Globalization.getString("spirit.14"),TextFormatLib.format_0xffed89_12px);
         this.downLb.x = 61;
         this.downLb.y = this.midLb.y + 20;
         addChild(this.downLb);
      }
      
      private function getAwardHandler(param1:MouseEvent) : void
      {
         if(this.awardArr.length > MainData.getInstance().bagData.userBag.getLastGridsNum())
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_SPIRIT_SCENE_GETHUNTREWARD);
         PopUpCenter.removePopUp(SpiritGetAwardWinAlt.NAME);
      }
      
      override public function dispose() : void
      {
         if(this.mView)
         {
            this.mView.dispose();
         }
         super.dispose();
      }
      
      override public function get posHeight() : Number
      {
         return 350;
      }
   }
}

import flash.display.Sprite;
import game.manager.XmlManager;
import mmo.ui.container.UIBox;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.scrollPane.ScrollPane;
import mmo.ui.control.slot.Slot;
import mmo.ui.control.slot.SlotTemplete;

class MysteryViewSp extends UISprite
{
   
   private var comBg:UISkin;
   
   private var scrollPane:ScrollPane;
   
   private var viewBox:UIBox;
   
   private var MAX_NUM_SHOW:int = 5;
   
   private var itemArr:Array = [];
   
   private var spiritArr:Array;
   
   public function MysteryViewSp(param1:Array)
   {
      super();
      this.spiritArr = param1;
      this.initComp();
   }
   
   private function initComp() : void
   {
      this.scrollPane = new ScrollPane(420 - 185 + 82,230 - 50);
      this.scrollPane.x = 5;
      this.scrollPane.y = 70;
      addChild(this.scrollPane);
      var _loc1_:Sprite = new Sprite();
      _loc1_.x = 20;
      _loc1_.y = 5;
      this.scrollPane.addToPane(_loc1_);
      this.viewBox = new UIBox();
      this.viewBox.x = 0;
      this.viewBox.y = 3;
      this.viewBox.lineMaxChildrenNumber = this.MAX_NUM_SHOW;
      this.viewBox.rowSpace = 7;
      this.viewBox.lineSpace = 10;
      _loc1_.addChild(this.viewBox);
      this.initXml();
   }
   
   private function initXml() : void
   {
      var ob:Object = null;
      var littid:String = null;
      var itemArr:Array = null;
      var idarr:Array = [];
      var n:int = 0;
      while(n < this.spiritArr.length)
      {
         ob = new Object();
         littid = this.spiritArr[n][0];
         itemArr = String(XmlManager.genius_searching_rewardXml.children().(@id == littid).attribute("reward_item")).split("|");
         ob.itemid = int(itemArr[0]);
         ob.itemNum = int(this.spiritArr[n][1]) * int(itemArr[1]);
         idarr.push(ob);
         n++;
      }
      this.initItemIcon(idarr);
   }
   
   private function initItemIcon(param1:Array) : void
   {
      var _loc3_:Slot = null;
      var _loc4_:int = 0;
      var _loc5_:SlotTemplete = null;
      var _loc2_:int = 0;
      while(_loc2_ < param1.length)
      {
         _loc3_ = new Slot();
         _loc4_ = int(param1[_loc2_].itemid);
         _loc5_ = new SlotTemplete();
         _loc5_.tempID = _loc4_;
         _loc5_.num = int(param1[_loc2_].itemNum);
         _loc3_.setItem(_loc5_,false,false,false,false);
         this.viewBox.addChild(_loc3_);
         this.viewBox.refresh();
         _loc2_++;
      }
   }
}
