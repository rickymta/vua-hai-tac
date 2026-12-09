package astrolabe.view.tips
{
   import astrolabe.utill.AstrolabeUtill;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BigMainStarTips extends UISprite
   {
      
      private static var _instance:BigMainStarTips;
      
      private var starName:Label;
      
      private var currentLv:Label;
      
      private var full:Label;
      
      private var currentPropertys:Propertys;
      
      private var nextPropertys:Propertys;
      
      private var nextLvLable:Label;
      
      private var nextLv:Label;
      
      private var stoneNum:Label;
      
      private var bgui:UISkin;
      
      private var line:UISkin;
      
      public function BigMainStarTips()
      {
         super();
         this.bgui = UIManager.getUISkin("info_bg");
         addChild(this.bgui);
         this.bgui.width = 143;
         this.line = UIManager.getUISkin("split_line2");
         this.line.visible = false;
         this.line.x = 3;
         addChild(this.line);
         this.line.width = 137;
         this.starName = new Label(Globalization.getString("Astrolabe.button.now"),TextFormatLib.format_0xFFB932_12px);
         this.starName.x = 5;
         this.starName.y = 5;
         addChild(this.starName);
         this.currentLv = new Label("3阶8级",TextFormatLib.format_0xFFB932_12px);
         this.currentLv.x = 5;
         this.currentLv.y = 25;
         addChild(this.currentLv);
         this.currentPropertys = new Propertys(Globalization.getString("Astrolabe.button.attr"));
         this.currentPropertys.x = 5;
         addChild(this.currentPropertys);
         this.nextPropertys = new Propertys(Globalization.getString("Astrolabe.button.attr"));
         this.nextPropertys.x = 5;
         addChild(this.nextPropertys);
         this.nextLvLable = new Label(Globalization.getString("Astrolabe.button.nextLevel"),TextFormatLib.format_0xFFB932_12px);
         this.nextLvLable.x = 5;
         addChild(this.nextLvLable);
         this.nextLv = new Label("3阶8级",TextFormatLib.format_0xFFB932_12px);
         this.nextLv.x = 5;
         addChild(this.nextLv);
         this.full = new Label(Globalization.getString("Astrolabe.button.maxLevel"),TextFormatLib.format_0xFFB932_12px);
         this.full.x = 5;
         this.full.visible = false;
         addChild(this.full);
         this.stoneNum = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.stoneNum.x = 5;
         addChild(this.stoneNum);
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public static function get instance() : BigMainStarTips
      {
         if(!_instance)
         {
            _instance = new BigMainStarTips();
         }
         return _instance;
      }
      
      public function show(param1:Object) : void
      {
         if(MainData.getInstance().astrolabeData.mainLevel == 0)
         {
            this.showInit();
         }
         else if(MainData.getInstance().astrolabeData.isMaxLevel)
         {
            this.showFull();
         }
         else
         {
            this.showNormal();
         }
         this.x = param1.tipPoint.x;
         this.y = param1.tipPoint.y;
         Core.topView.addChild(this);
      }
      
      private function showNormal() : void
      {
         this.currentLv.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeBigMainStarTip.1"),AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel).step,AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel).lv);
         var _loc1_:int = int(MainData.getInstance().astrolabeData.mainLevel);
         var _loc2_:XML = AstrolabeUtill.getMainStarXmlByMainLv(_loc1_);
         var _loc3_:Dictionary = new Dictionary();
         _loc3_[String(_loc2_.@astAttr1)] = String(_loc2_.@astAttr1Value);
         _loc3_[String(_loc2_.@astAttr2)] = String(_loc2_.@astAttr2Value);
         _loc3_[String(_loc2_.@astAttr3)] = String(_loc2_.@astAttr3Value);
         _loc3_[String(_loc2_.@astAttr4)] = String(_loc2_.@astAttr4Value);
         _loc3_[String(_loc2_.@astAttr5)] = String(_loc2_.@astAttr5Value);
         this.currentPropertys.y = 45;
         this.currentPropertys.setContent(_loc3_);
         this.currentPropertys.visible = true;
         this.line.visible = true;
         this.line.y = this.currentPropertys.y + this.currentPropertys.height;
         this.nextLvLable.y = this.line.y + 3;
         this.nextLv.y = this.nextLvLable.y + 20;
         this.nextLv.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeBigMainStarTip.1"),AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel + 1).step,AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel + 1).lv);
         var _loc4_:XML = AstrolabeUtill.getMainStarXmlByMainLv(_loc1_ + 1);
         _loc3_ = new Dictionary();
         _loc3_[String(_loc4_.@astAttr1)] = String(_loc4_.@astAttr1Value);
         _loc3_[String(_loc4_.@astAttr2)] = String(_loc4_.@astAttr2Value);
         _loc3_[String(_loc4_.@astAttr3)] = String(_loc4_.@astAttr3Value);
         _loc3_[String(_loc4_.@astAttr4)] = String(_loc4_.@astAttr4Value);
         _loc3_[String(_loc4_.@astAttr5)] = String(_loc4_.@astAttr5Value);
         this.nextPropertys.y = this.nextLv.y + 20;
         this.nextPropertys.setContent(_loc3_);
         this.stoneNum.y = this.nextPropertys.y + this.nextPropertys.height;
         this.stoneNum.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeDowerStarTip.1"),AstrolabeUtill.stoneNeed(_loc4_.@astId));
         this.bgui.height = 53 + 3 + (3 + this.nextPropertys.labelNum + this.currentPropertys.labelNum + 2) * 20;
      }
      
      private function showFull() : void
      {
         this.currentLv.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeBigMainStarTip.1"),AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel).step,AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel).lv);
         var _loc1_:int = int(MainData.getInstance().astrolabeData.mainLevel);
         var _loc2_:XML = AstrolabeUtill.getMainStarXmlByMainLv(_loc1_);
         var _loc3_:Dictionary = new Dictionary();
         _loc3_[String(_loc2_.@astAttr1)] = String(_loc2_.@astAttr1Value);
         _loc3_[String(_loc2_.@astAttr2)] = String(_loc2_.@astAttr2Value);
         _loc3_[String(_loc2_.@astAttr3)] = String(_loc2_.@astAttr3Value);
         _loc3_[String(_loc2_.@astAttr4)] = String(_loc2_.@astAttr4Value);
         _loc3_[String(_loc2_.@astAttr5)] = String(_loc2_.@astAttr5Value);
         this.currentPropertys.y = 45;
         this.currentPropertys.setContent(_loc3_);
         this.full.visible = true;
         this.full.y = this.currentPropertys.y + this.currentPropertys.height;
         this.nextPropertys.visible = false;
         this.nextLvLable.visible = false;
         this.nextLv.visible = false;
         this.stoneNum.visible = false;
         this.line.visible = false;
         this.bgui.height = 53 + (2 + this.nextPropertys.labelNum + 1) * 20;
      }
      
      private function showInit() : void
      {
         var _loc1_:int = int(MainData.getInstance().astrolabeData.mainLevel);
         this.currentLv.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeBigMainStarTip.1"),AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel).step,AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel).lv);
         this.currentPropertys.visible = false;
         this.nextLvLable.y = 45;
         this.nextLvLable.visible = true;
         this.nextLv.y = this.nextLvLable.y + 20;
         this.nextLv.visible = true;
         this.nextLv.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeBigMainStarTip.1"),AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel + 1).step,AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel + 1).lv);
         var _loc2_:XML = AstrolabeUtill.getMainStarXmlByMainLv(_loc1_ + 1);
         var _loc3_:Dictionary = new Dictionary();
         _loc3_[String(_loc2_.@astAttr1)] = String(_loc2_.@astAttr1Value);
         _loc3_[String(_loc2_.@astAttr2)] = String(_loc2_.@astAttr2Value);
         _loc3_[String(_loc2_.@astAttr3)] = String(_loc2_.@astAttr3Value);
         _loc3_[String(_loc2_.@astAttr4)] = String(_loc2_.@astAttr4Value);
         _loc3_[String(_loc2_.@astAttr5)] = String(_loc2_.@astAttr5Value);
         this.nextPropertys.y = this.nextLv.y + 20;
         this.nextPropertys.setContent(_loc3_);
         this.stoneNum.y = this.nextPropertys.y + this.nextPropertys.height;
         this.stoneNum.visible = true;
         this.stoneNum.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeDowerStarTip.1"),AstrolabeUtill.stoneNeed(_loc2_.@astId));
         this.full.visible = false;
         this.line.visible = false;
         this.bgui.height = 53 + (3 + this.nextPropertys.labelNum + 1) * 20;
      }
      
      public function hide() : void
      {
         this.currentPropertys.clear();
         this.nextPropertys.clear();
         if(this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
   }
}

