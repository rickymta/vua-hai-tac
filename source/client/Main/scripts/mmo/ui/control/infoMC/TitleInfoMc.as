package mmo.ui.control.infoMC
{
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.manager.UIManager;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.user.TitleData;
   import game.xmlParsers.user.TitleManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TitleInfoMc extends UISprite
   {
      
      private static var _infoMc:TitleInfoMc;
      
      private static var _parentContainer:DisplayObjectContainer;
      
      private static var _titleData:TitleData;
      
      private var _infoBg:UISkin;
      
      private var _splitTop:UISkin;
      
      private var _splitBottom:UISkin;
      
      public function TitleInfoMc()
      {
         super();
      }
      
      public static function setParentContainer(param1:DisplayObjectContainer) : void
      {
         _parentContainer = param1;
      }
      
      public static function setContent(param1:int, param2:int = 180) : void
      {
         _titleData = TitleManager.getInstance().getTitleNameByID(param1);
         if(_titleData == null)
         {
            return;
         }
         if(_infoMc == null)
         {
            _infoMc = new TitleInfoMc();
         }
         _infoMc.dispose();
         _infoMc.addBg();
         var _loc3_:Number = _infoMc.setTitleContent(_titleData);
         _infoMc.updateBgSize(param2,_loc3_);
      }
      
      public static function show(param1:Point, param2:Number = 0) : void
      {
         if(Boolean(_infoMc) && Boolean(_infoMc.parent))
         {
            hide();
         }
         if(_infoMc)
         {
            _parentContainer.addChild(_infoMc);
            _infoMc.setPoint(param1,param2);
         }
      }
      
      public static function hide() : void
      {
         _infoMc && _infoMc.parent && _infoMc.parent.removeChild(_infoMc);
         _infoMc && _infoMc.dispose();
      }
      
      private function addBg() : void
      {
         this._infoBg = UIManager.getUISkin("info_bg");
         _infoMc.addChild(this._infoBg);
         this._splitTop = UIManager.getUISkin("split_line");
         _infoMc.addChild(this._splitTop);
         this._splitBottom = UIManager.getUISkin("split_line");
         _infoMc.addChild(this._splitBottom);
      }
      
      private function updateBgSize(param1:Number, param2:Number) : void
      {
         this._infoBg.setSize(param1,param2);
         this._splitTop.width = param1;
         this._splitBottom.width = param1;
      }
      
      private function setTitleContent(param1:TitleData) : Number
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Number = NaN;
         var _loc11_:IAffix = null;
         var _loc12_:Label = null;
         var _loc2_:uint = 5;
         var _loc3_:uint = 6;
         var _loc4_:Label = new Label(param1.titleName,TextFormatLib.format_Verdana_0xFFFFFF_12px);
         _loc4_.x = _loc2_;
         _loc4_.y = _loc3_;
         this.addChild(_loc4_);
         this._splitTop.y = _loc4_.y + _loc4_.height;
         _loc3_ += this._splitTop.y;
         var _loc5_:Label = new Label(param1.titleDes,TextFormatLib.format_Verdana_0xFFFFFF_12px);
         _loc5_.x = _loc2_;
         _loc5_.width = 170;
         _loc5_.wordWrap = true;
         this.addChild(_loc5_);
         this._splitBottom.visible = false;
         var _loc6_:Array = param1.propertiesAddValues;
         if(_loc6_ != null && _loc6_.length != 0)
         {
            _loc7_ = int(_loc6_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc7_)
            {
               _loc9_ = int(_loc6_[_loc8_].property);
               _loc10_ = Number(_loc6_[_loc8_].value);
               _loc11_ = AffixManager.creatAffix(_loc9_,_loc10_);
               _loc12_ = new Label(_loc11_.print(),TextFormatLib.format_Verdana_0xFFFFFF_12px);
               _loc12_.x = _loc2_;
               _loc12_.y = _loc3_;
               this.addChild(_loc12_);
               _loc3_ += _loc12_.height;
               _loc8_++;
            }
            this._splitBottom.y = _loc3_;
            this._splitBottom.visible = true;
            _loc3_ += 3;
         }
         _loc5_.y = _loc3_;
         _loc3_ += _loc5_.height;
         return _loc3_ + 5;
      }
      
      private function setPoint(param1:Point, param2:Number) : void
      {
         if(param1.x + _infoMc.width > _parentContainer.stage.stageWidth)
         {
            param1.x -= _infoMc.width;
         }
         if(param1.y + _infoMc.height > _parentContainer.stage.stageHeight)
         {
            param1.y = param1.y - _infoMc.height + param2;
            if(param1.y < 0)
            {
               param1.y = 10;
            }
         }
         this.x = param1.x;
         this.y = param1.y;
      }
   }
}

