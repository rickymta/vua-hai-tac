package astrolabe.view
{
   import astrolabe.view.utils.GL;
   import astrolabe.view.utils.TextureName;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.TipAbleLabel;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class AstrolabeGiftFacGroup extends UISprite
   {
      
      private var _showData:Array;
      
      private var _h:Number;
      
      private var _content:UISprite;
      
      public function AstrolabeGiftFacGroup(param1:Number, param2:Array)
      {
         super();
         this._h = param1;
         this._showData = param2;
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.TRAIN_BG)) as UISkin;
         _loc2_.setSize(204,this._h);
         this._content = addChild(new UISprite()) as UISprite;
         this._content.y = 6;
         this._setContent(this._showData);
      }
      
      private function _setContent(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc6_:UISprite = null;
         var _loc7_:TipAbleLabel = null;
         var _loc8_:int = 0;
         var _loc10_:Boolean = false;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc16_:String = null;
         var _loc17_:Number = NaN;
         var _loc2_:Array = param1[0];
         var _loc3_:Array = param1[1];
         var _loc4_:int = int(_loc2_.length);
         var _loc9_:Number = 25;
         var _loc13_:Label = addChild(new Label(_loc3_[0],TextFormatLib.format_0xEBCE82_12px_center)) as Label;
         _loc13_.y = 4;
         _loc13_.autoSize = TextFieldAutoSize.CENTER;
         _loc13_.width = 204;
         this._createSplit(this,26,198);
         var _loc14_:UISprite = addChild(new UISprite()) as UISprite;
         _loc14_.x = 4;
         _loc14_.y = 30;
         var _loc15_:Label = addChild(new Label(_loc3_[1],TextFormatLib.format_0xebce82_12px)) as Label;
         _loc15_.x = 6;
         _loc15_.y = 104;
         _loc15_.wordWrap = true;
         _loc15_.width = 198;
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc14_.addChild(new UISprite()) as UISprite;
            _loc6_.addChild(new Label(Globalization.getString(GL.SKILL_PREFIX + (9 + _loc5_)),TextFormatLib.format_0xffb932_12px)) as Label;
            _loc12_ = _loc5_ % 2;
            _loc17_ = _loc2_[_loc5_] / 10000;
            if(_loc12_)
            {
               _loc16_ = HeroDataUtil.getHeroDefGiftLevelString(_loc17_);
            }
            else
            {
               _loc16_ = HeroDataUtil.getHeroAttGiftLevelString(_loc17_);
            }
            _loc7_ = _loc6_.addChild(new TipAbleLabel(Globalization.getString(GL.SKILL_PREFIX + (9 + _loc5_)),TextFormatLib.format_Verdana_0xFFFFFF_12px)) as TipAbleLabel;
            _loc7_.x = 32;
            _loc7_.value = NumberHelper.getNumberString(_loc17_,2);
            _loc7_.text = _loc16_;
            _loc6_.x = _loc12_ * 94;
            _loc8_ = _loc5_ >> 1;
            if(_loc8_ == 0 || _loc11_ != _loc8_)
            {
               _loc10_ = true;
            }
            _loc11_ = _loc8_;
            _loc6_.y = _loc8_ * _loc9_;
            if(_loc10_)
            {
               this._createSplit(_loc14_,_loc6_.y + _loc9_ - 5,198);
               _loc10_ = false;
            }
            _loc5_++;
         }
      }
      
      private function _createSplit(param1:Sprite, param2:Number, param3:Number, param4:String = "split_line") : void
      {
         var _loc5_:UISkin = param1.addChildAt(UIManager.getUISkin(param4),0) as UISkin;
         _loc5_.y = param2;
         _loc5_.setSize(param3,2);
      }
   }
}

