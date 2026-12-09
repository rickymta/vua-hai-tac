package astrolabe.view.tips
{
   import astrolabe.utill.AstrolabeUtill;
   import flash.utils.Dictionary;
   import game.data.user.AstrolabeConst;
   import game.data.user.AstrolabeNode;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DowerStarTips extends UISprite
   {
      
      private static var _instance:DowerStarTips;
      
      private var starName:Label;
      
      private var propertys:Propertys;
      
      private var stoneNum:Label;
      
      private var full:Label;
      
      private var bgui:UISkin;
      
      private var limti:Limit;
      
      private var line:UISkin;
      
      public function DowerStarTips()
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
         this.starName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.starName.x = 5;
         this.starName.y = 5;
         addChild(this.starName);
         this.propertys = new Propertys(Globalization.getString("Astrolabe.button.perLevel"));
         this.propertys.x = 5;
         this.propertys.y = 25;
         addChild(this.propertys);
         this.stoneNum = new Label(Globalization.getString("Astrolabe.button.upgradeneed"),TextFormatLib.format_0xFFB932_12px);
         this.stoneNum.x = 5;
         this.stoneNum.y = 105;
         this.stoneNum.visible = false;
         addChild(this.stoneNum);
         this.full = new Label(Globalization.getString("Astrolabe.button.maxLevel"),TextFormatLib.format_0xFFB932_12px);
         this.full.x = 5;
         this.full.y = 105;
         this.full.visible = false;
         addChild(this.full);
         this.limti = new Limit();
         this.limti.x = 5;
         addChild(this.limti);
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public static function get instance() : DowerStarTips
      {
         if(!_instance)
         {
            _instance = new DowerStarTips();
         }
         return _instance;
      }
      
      public function show(param1:Object) : void
      {
         var _loc2_:AstrolabeNode = param1.node;
         var _loc3_:XML = param1.starXMl;
         this.starName.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeDowerStarTip.2"),String(_loc3_.@astName),param1.node.level);
         var _loc4_:Dictionary = new Dictionary();
         _loc4_[String(_loc3_.@astAttr1)] = String(_loc3_.@astAttr1Value);
         _loc4_[String(_loc3_.@astAttr2)] = String(_loc3_.@astAttr2Value);
         _loc4_[String(_loc3_.@astAttr3)] = String(_loc3_.@astAttr3Value);
         _loc4_[String(_loc3_.@astAttr4)] = String(_loc3_.@astAttr4Value);
         _loc4_[String(_loc3_.@astAttr5)] = String(_loc3_.@astAttr5Value);
         this.propertys.setContent(_loc4_);
         this.full.y = this.propertys.y + this.propertys.height;
         this.stoneNum.y = this.full.y;
         this.full.visible = _loc3_.@astLevelLimit == _loc2_.level;
         this.stoneNum.visible = !this.full.visible;
         this.stoneNum.htmlText = StringUtil.substitute(Globalization.getString("AstrolabeDowerStarTip.1"),AstrolabeUtill.stoneNeed(_loc2_.id));
         if(_loc2_.state == AstrolabeConst.NOT_ACTIVE && _loc3_.@astOpenPremiss != "")
         {
            this.line.visible = true;
            this.line.y = this.full.y + 20;
            this.limti.y = this.line.y + 3;
            this.limti.setContent(_loc3_);
         }
         this.bgui.height = 53 + this.propertys.height + 20 * this.limti.labelNum;
         this.x = param1.tipPoint.x;
         this.y = param1.tipPoint.y;
         Core.topView.addChild(this);
      }
      
      public function hide() : void
      {
         this.line.visible = false;
         this.propertys.clear();
         this.limti.clear();
         if(this.parent != null)
         {
            this.parent.removeChild(this);
         }
      }
   }
}

