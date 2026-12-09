package cruise.view.mc.component
{
   import cruise.manager.CruiseIslandData;
   import cruise.manager.CruiseManager;
   import cruise.view.mc.CruiseTipsInfo;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class CruiseIslandMc extends Sprite
   {
      
      private var _id:int;
      
      private var _islandBgLight:UISkin;
      
      private var _islandIcon:Icon;
      
      private var _islandBg:Icon;
      
      private var _typeIcon:Icon;
      
      private var _islandData:CruiseIslandData;
      
      private var infoRect:Rectangle = new Rectangle();
      
      public function CruiseIslandMc()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.buttonMode = true;
         this._islandBgLight = UIManager.getUISkin("islandBgLight");
         this.addChild(this._islandBgLight);
         this._islandBgLight.visible = false;
         this._islandBgLight.x = -this._islandBgLight.width / 2;
         this._islandBgLight.y = -this._islandBgLight.height / 2;
         this._islandBg = new Icon();
         this._islandBg.x = -69;
         this._islandBg.y = -53;
         this.addChild(this._islandBg);
         this._islandIcon = new Icon();
         this._typeIcon = new Icon();
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onRollOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onRollOut);
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Point = this.localToGlobal(new Point(70,-53));
         CruiseManager.islandInfoMc.show(this._islandData,_loc2_);
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         var _loc2_:CruiseTipsInfo = CruiseManager.islandInfoMc;
         this.infoRect.x = _loc2_.x;
         this.infoRect.y = _loc2_.y;
         this.infoRect.width = _loc2_.width;
         this.infoRect.height = _loc2_.height;
         if(this.infoRect.contains(param1.stageX,param1.stageY))
         {
            stage.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
            return;
         }
         _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:CruiseTipsInfo = null;
         if(!this.infoRect.contains(stage.mouseX,stage.mouseY))
         {
            stage.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
            _loc2_ = CruiseManager.islandInfoMc;
            _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
         }
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get islandData() : CruiseIslandData
      {
         return this._islandData;
      }
      
      public function set islandData(param1:CruiseIslandData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:UISkin = null;
         var _loc5_:Label = null;
         var _loc6_:Point = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:String = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:UISkin = null;
         this._islandData = param1;
         this._id = this._islandData.id;
         var _loc2_:Array = CruiseManager.getIslandImgSize(int(this._islandData.islandUrl));
         if(int(this._islandData.islandBgUrl) != 0)
         {
            this._islandBg.setData(UrlManager.getCruiseUrl("islandBg" + this._islandData.islandBgUrl));
         }
         else
         {
            this._islandBg.clear();
         }
         this._islandIcon.setData(UrlManager.getCruiseUrl("island" + this._islandData.islandUrl));
         this._islandIcon.x = -_loc2_[0] / 2;
         this._islandIcon.y = _loc2_[1];
         for each(_loc3_ in this._islandData.nextNode)
         {
            _loc6_ = CruiseManager.getNodePointById(_loc3_);
            _loc7_ = _loc6_.x - this._islandData.position[0];
            _loc8_ = _loc6_.y - this._islandData.position[1];
            if(Math.abs(_loc7_) > Math.abs(_loc8_))
            {
               _loc9_ = _loc7_ > 0 ? "cruiseMapRight" : "cruiseMapLeft";
               _loc10_ = _loc7_ > 0 ? 78 : -122;
               _loc11_ = -24;
            }
            else
            {
               _loc9_ = _loc8_ > 0 ? "cruiseMapDown" : "cruiseMapUp";
               _loc11_ = _loc8_ > 0 ? 63 : -100;
               _loc10_ = -22;
            }
            _loc12_ = UIManager.getUISkin(_loc9_);
            _loc12_.x = _loc10_;
            _loc12_.y = _loc11_;
            this.addChild(_loc12_);
         }
         this.addChild(this._islandIcon);
         _loc4_ = UIManager.getUISkin("text_bg_8");
         _loc4_.setSize(106,24);
         _loc4_.x = -53;
         _loc4_.y = 24;
         this.addChild(_loc4_);
         _loc5_ = new Label(this._islandData.islandName,TextFormatLib.format_0xFFED89_12px);
         _loc5_.x = -_loc5_.textWidth / 2;
         _loc5_.y = 24;
         this.addChild(_loc5_);
      }
      
      public function set isSelect(param1:Boolean) : void
      {
         this._islandBgLight.visible = param1;
      }
   }
}

