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
   
   public class MainStarTips extends UISprite
   {
      
      private static var _instance:MainStarTips;
      
      private var starName:Label;
      
      private var property1:Label;
      
      private var property2:Label;
      
      private var property3:Label;
      
      private var propertys:Propertys;
      
      private var bgui:UISkin;
      
      public function MainStarTips()
      {
         super();
         this.bgui = UIManager.getUISkin("info_bg");
         addChild(this.bgui);
         this.bgui.width = 123;
         this.starName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.starName.x = 5;
         this.starName.y = 5;
         addChild(this.starName);
         this.propertys = new Propertys(Globalization.getString("Astrolabe.button.mainattr"));
         this.propertys.x = 5;
         this.propertys.y = 25;
         addChild(this.propertys);
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public static function get instance() : MainStarTips
      {
         if(!_instance)
         {
            _instance = new MainStarTips();
         }
         return _instance;
      }
      
      public function show(param1:Object) : void
      {
         var _loc2_:XML = param1.starXMl;
         this.starName.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeMainStarTip.1"),AstrolabeUtill.getStepBuyLV(MainData.getInstance().astrolabeData.mainLevel).step,param1.index + 1);
         var _loc3_:Dictionary = new Dictionary();
         _loc3_[String(_loc2_.@astAttr1)] = String(_loc2_.@astAttr1Value);
         _loc3_[String(_loc2_.@astAttr2)] = String(_loc2_.@astAttr2Value);
         _loc3_[String(_loc2_.@astAttr3)] = String(_loc2_.@astAttr3Value);
         _loc3_[String(_loc2_.@astAttr4)] = String(_loc2_.@astAttr4Value);
         _loc3_[String(_loc2_.@astAttr5)] = String(_loc2_.@astAttr5Value);
         this.propertys.setContent(_loc3_);
         this.bgui.height = this.propertys.height + 33;
         this.x = param1.tipPoint.x;
         this.y = param1.tipPoint.y;
         Core.topView.addChild(this);
      }
      
      public function hide() : void
      {
         this.propertys.clear();
         if(this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
   }
}

