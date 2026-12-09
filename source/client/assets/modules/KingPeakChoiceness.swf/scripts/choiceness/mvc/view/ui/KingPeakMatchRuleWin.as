package choiceness.mvc.view.ui
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class KingPeakMatchRuleWin extends PopUpWindow
   {
      
      public static const NAME:String = "choiceness.mvc.view.ui.KingPeakMatchRuleWin";
      
      private var _width:Number = 463;
      
      private var _height:Number = 376;
      
      public function KingPeakMatchRuleWin(param1:int = 100, param2:int = 100)
      {
         var _loc7_:XML = null;
         var _loc8_:Button = null;
         var _loc9_:Label = null;
         var _loc10_:Label = null;
         var _loc11_:String = null;
         super(this._width,this._height);
         setTitleImageData(AssetManager.getImgData("matchrule"));
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc3_.x = 8;
         _loc3_.y = 34;
         _loc3_.setSize(446,292);
         this.addChild(_loc3_);
         var _loc4_:ScrollPane = new ScrollPane(428,272);
         _loc4_.y = 42;
         _loc4_.x = 20;
         this.addChild(_loc4_);
         var _loc5_:XMLList = XmlManager.getXml("peak_fight_content").elements();
         var _loc6_:Number = 0;
         for each(_loc7_ in _loc5_)
         {
            _loc9_ = new Label("",TextFormatLib.format_0xFFB932_14px_center);
            _loc9_.width = 410;
            _loc9_.multiline = true;
            _loc9_.wordWrap = true;
            _loc10_ = new Label("",TextFormatLib.format_0xFFB932_12px);
            _loc10_.width = 410;
            _loc10_.multiline = true;
            _loc10_.wordWrap = true;
            _loc11_ = "<font color = \'#ffed89\' size=\'14\' align=\'center\'>" + String(_loc7_.@title) + "</font><br/>";
            _loc9_.htmlText = _loc11_;
            _loc4_.addToPane(_loc9_);
            _loc9_.textColor = 16772489;
            _loc9_.y = _loc6_;
            _loc11_ = String(_loc7_.toString());
            _loc10_.htmlText = _loc11_;
            _loc10_.textColor = 16772489;
            _loc10_.y = _loc9_.y + _loc9_.height;
            _loc4_.addToPane(_loc10_);
            _loc6_ = _loc10_.y + _loc10_.height;
         }
         _loc8_ = new Button(Globalization.getString("matchRule.1"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc8_.x = this._width - _loc8_.width >> 1;
         _loc8_.y = this._height - 40;
         this.addChild(_loc8_);
         _loc8_.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.x = 535;
         this.y = 140;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function get posHeight() : Number
      {
         return this._height;
      }
   }
}

