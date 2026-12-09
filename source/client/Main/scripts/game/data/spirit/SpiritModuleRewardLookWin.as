package game.data.spirit
{
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SpiritModuleRewardLookWin extends PopUpWindow
   {
      
      public static const NAME:String = "SpiritModuleRewardLookWin";
      
      private var tab:TabPane;
      
      private var mView:MysteryViewSp;
      
      public var spiritId:String;
      
      private var tipsLab:Label;
      
      public function SpiritModuleRewardLookWin(param1:String)
      {
         var bg:UISkin = null;
         var spiritName:String = null;
         var curQuality:int = 0;
         var colorStr:String = null;
         var strva:String = null;
         var curTid:String = param1;
         super(450 - 185,330 - 36);
         this.setTitleImageData(UIManager.getUISkin("spiritLookAwardTitle").bitmapData,-10);
         this.spiritId = curTid;
         bg = UIManager.getUISkin("group_bg");
         bg.width = 425 - 185;
         bg.height = 245;
         bg.y = 45 - 10;
         bg.x = 12;
         addChild(bg);
         this.mView = new MysteryViewSp(String(this.spiritId));
         this.mView.y = 0;
         addChild(this.mView);
         this.tipsLab = new Label("",TextFormatLib.gold_12px);
         this.tipsLab.x = 25;
         this.tipsLab.y = 45;
         addChild(this.tipsLab);
         spiritName = String(XmlManager.geniusXml.children().(@id == spiritId).attribute("name"));
         curQuality = int(XmlManager.geniusXml.children().(@id == spiritId).attribute("quality"));
         colorStr = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(curQuality));
         strva = StringUtil.substitute(Globalization.getString("spirit.9"),colorStr,spiritName);
         this.tipsLab.htmlText = strva;
      }
      
      override public function dispose() : void
      {
         this.mView.dispose();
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
   
   private var MAX_NUM_SHOW:int = 4;
   
   private var itemArr:Array = [];
   
   private var spiritTid:String;
   
   public function MysteryViewSp(param1:String)
   {
      super();
      this.spiritTid = param1;
      this.initComp();
   }
   
   private function initComp() : void
   {
      this.scrollPane = new ScrollPane(420 - 175,230 - 25);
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
      var idarr:Array = null;
      var curArr:Array = null;
      var n:int = 0;
      var littid:String = null;
      var itemArr:Array = null;
      idarr = [];
      curArr = String(XmlManager.geniusXml.children().(@id == spiritTid).attribute("searching_reward_id")).split(",");
      n = 0;
      while(n < curArr.length)
      {
         littid = curArr[n];
         itemArr = String(XmlManager.genius_searching_rewardXml.children().(@id == littid).attribute("reward_item")).split("|");
         idarr.push(int(itemArr[0]));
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
         _loc4_ = int(param1[_loc2_]);
         _loc5_ = new SlotTemplete();
         _loc5_.tempID = _loc4_;
         _loc3_.setItem(_loc5_,false,false,false,false);
         this.viewBox.addChild(_loc3_);
         this.viewBox.refresh();
         _loc2_++;
      }
   }
}
