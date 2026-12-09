package game.modules.seaSoul.view.component
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.UIManager;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.manager.StarfishInfo;
   import game.modules.seaSoul.view.ui.SeaSoulTipsInfo;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   
   public class StarfishItemMc extends Sprite
   {
      
      private var _id:int;
      
      private var _palaceId:int;
      
      private var _status:int;
      
      private var _openBg:UISkin;
      
      private var _lockBg:UISkin;
      
      private var _openImg:UISkin;
      
      private var _lockImg:UISkin;
      
      private var _nextOpen:UISkin;
      
      private var _propertyImg:Bitmap;
      
      private var _propertyValueImg:Bitmap;
      
      public function StarfishItemMc()
      {
         super();
         this._openBg = UIManager.getUISkin("starfishBgActi");
         this._openBg.x = -38;
         this._openBg.y = -36;
         this.addChild(this._openBg);
         this._openBg.visible = false;
         this._lockBg = UIManager.getUISkin("starfishBgNormal");
         this._lockBg.x = -38;
         this._lockBg.y = -36;
         this.addChild(this._lockBg);
         this._lockBg.visible = false;
         this._lockImg = UIManager.getUISkin("lockStarfish");
         this._lockImg.x = -28;
         this._lockImg.y = -29;
         this.addChild(this._lockImg);
         this._lockImg.visible = false;
         this._openImg = UIManager.getUISkin("activeStarfish");
         this._openImg.x = -27;
         this._openImg.y = -29;
         this.addChild(this._openImg);
         this._openImg.visible = false;
         this._nextOpen = UIManager.getUISkin("nextActiveStar");
         this._nextOpen.x = -28;
         this._nextOpen.y = -29;
         this.addChild(this._nextOpen);
         this._nextOpen.visible = false;
         this._propertyImg = new Bitmap();
         this._propertyImg.x = -35;
         this._propertyImg.y = 30;
         this.addChild(this._propertyImg);
         this._propertyValueImg = new Bitmap();
         this._propertyValueImg.y = 31;
         this.addChild(this._propertyValueImg);
         this.x = -38;
         this.y = -36;
         this.mouseChildren = false;
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onRollOver);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onRollOut);
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Point = this.localToGlobal(new Point(0,30));
         SeaSoulManager.addPropertyTips.showStarProperty(this._palaceId,this._id,_loc2_);
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         var _loc2_:SeaSoulTipsInfo = SeaSoulManager.addPropertyTips;
         _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
      }
      
      public function setData(param1:int, param2:int, param3:int, param4:Boolean) : void
      {
         this._palaceId = param1;
         this._id = param2;
         var _loc5_:StarfishInfo = SeaSoulManager.getStarfishInfoById(param2);
         var _loc6_:int = SeaSoulManager.getIndexByPropertyId(_loc5_.addPropertyId);
         this._propertyImg.bitmapData = UIManager.getUISkin("seaSoulProperty" + _loc6_).bitmapData;
         var _loc7_:BitmapData = SeaSoulManager.getPropertyImage(_loc5_.addPropertyValue);
         this._propertyValueImg.bitmapData = _loc7_;
         this.updateStatus(param3,param4);
      }
      
      public function updateStatus(param1:int, param2:Boolean) : void
      {
         this._lockImg.visible = param1 == 1 || param1 == 2 ? false : true;
         this._openImg.visible = param1 == 0 || param1 == 2 ? false : true;
         this._openBg.visible = param1 == 0 || param1 == 2 ? false : true;
         this._lockBg.visible = param1 == 1 ? false : true;
         this._nextOpen.visible = param1 == 0 || param1 == 1 ? false : true;
         this._propertyImg.filters = param1 == 1 ? [] : [FilterLib.enbaleFilter];
         this._propertyValueImg.filters = param1 == 1 ? [] : [FilterLib.enbaleFilter];
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get palaceId() : int
      {
         return this._palaceId;
      }
   }
}

