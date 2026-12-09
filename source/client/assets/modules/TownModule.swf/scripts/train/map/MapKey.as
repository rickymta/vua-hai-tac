package train.map
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.ui.Keyboard;
   import game.manager.AssetManager;
   import game.manager.KeyboardManager;
   import game.manager.MouseManager;
   import mmo.Core;
   import train.SceneVars;
   import train.com.extra.SceneTools;
   
   public class MapKey
   {
      
      private static var _ins:MapKey;
      
      public var stg:Stage;
      
      public var keyStatus:Point = new Point();
      
      private var _dic:Object;
      
      private var _dicMonitorKey:Object;
      
      private var _useFollowMouse:Boolean;
      
      private var _deylayMouseKey:uint;
      
      private var _fi:int;
      
      private var _isChange:Boolean;
      
      private var _lock:Boolean;
      
      private var _mouseShap:Sprite;
      
      public function MapKey()
      {
         super();
         this._mouseShap = new Sprite();
         var _loc1_:Bitmap = new Bitmap(AssetManager.getImgData("mouse_Direction"),"auto",true);
         this._mouseShap.addChild(_loc1_);
         _loc1_.y = _loc1_.height / -2;
         _loc1_.x = -20;
      }
      
      public static function get instance() : MapKey
      {
         if(!_ins)
         {
            _ins = new MapKey();
         }
         return _ins;
      }
      
      public function init(param1:Stage) : void
      {
         this._dic = {};
         this.keyStatus = new Point();
         this._dicMonitorKey = new Object();
         this._dicMonitorKey[Keyboard.LEFT] = true;
         this._dicMonitorKey[Keyboard.RIGHT] = true;
         this._dicMonitorKey[Keyboard.UP] = true;
         this._dicMonitorKey[Keyboard.DOWN] = true;
         this._lock = KeyboardManager.instance.lockState;
         this.stg = param1;
         this.stg.addEventListener(KeyboardEvent.KEY_UP,this.mouseKeyUp);
         this.stg.addEventListener(Event.ACTIVATE,this.resetKey);
         this.stg.addEventListener(Event.DEACTIVATE,this.resetKey);
         this.stg.addEventListener(KeyboardEvent.KEY_DOWN,this.mouseKeyDown);
         SceneVars.scene.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDonw_Map);
         SceneVars.scene.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp_Map);
         SceneVars.scene.addEventListener(MouseEvent.ROLL_OUT,this.mouseUp_Map);
      }
      
      public function changeLock() : void
      {
         this._lock = KeyboardManager.instance.lockState;
         if(this._lock)
         {
            this.resetKey(null);
         }
      }
      
      private function mouseDonw_Map(param1:Event) : void
      {
         var event:Event = param1;
         Core.frameAdv.clearForId(this._deylayMouseKey);
         this._deylayMouseKey = Core.frameAdv.delayedCall(20,function():void
         {
            setFollowMouse(true);
         });
      }
      
      private function setFollowMouse(param1:Boolean) : void
      {
         this._useFollowMouse = param1;
         if(param1)
         {
            MouseManager.ins.showMouse(this._mouseShap);
            this._fi = 6;
            Core.frameCenter.addFrame(this.listenFollowMouse);
         }
         else
         {
            MouseManager.ins.showMouse(null);
            Core.frameCenter.removeFrame(this.listenFollowMouse);
         }
      }
      
      private function listenFollowMouse() : void
      {
         var _loc1_:Point = null;
         this._mouseShap.rotation = SceneTools.getAngle(SceneVars.scene.mouseY - SceneVars.me.y,SceneVars.scene.mouseX - SceneVars.me.x);
         if(this._fi % 7 == 0)
         {
            _loc1_ = SceneTools.getAngleDirStep(SceneVars.me.x,SceneVars.me.y,SceneVars.scene.mouseX,SceneVars.scene.mouseY);
            this.resetChange(this.keyStatus.x,this.keyStatus.y,_loc1_.x,_loc1_.y);
            this.keyStatus = _loc1_;
         }
         ++this._fi;
      }
      
      public function get isChange() : Boolean
      {
         var _loc1_:Boolean = this._isChange;
         this._isChange = false;
         return _loc1_;
      }
      
      private function mouseUp_Map(param1:Event) : void
      {
         Core.frameAdv.clearForId(this._deylayMouseKey);
         if(this._useFollowMouse)
         {
            this.setFollowMouse(false);
            this.resetKeyStatus();
         }
      }
      
      private function resetKey(param1:Event) : void
      {
         this.keyStatus.x = 0;
         this.keyStatus.y = 0;
         this._dic = {};
      }
      
      private function resetChange(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(param1 != param3 || param2 != param4)
         {
            this._isChange = true;
         }
      }
      
      private function resetKeyStatus() : void
      {
         var _loc1_:int = int(this._dic[Keyboard.RIGHT]) - int(this._dic[Keyboard.LEFT]);
         var _loc2_:int = int(this._dic[Keyboard.DOWN]) - int(this._dic[Keyboard.UP]);
         this.resetChange(this.keyStatus.x,this.keyStatus.y,_loc1_,_loc2_);
         this.keyStatus.x = _loc1_;
         this.keyStatus.y = _loc2_;
      }
      
      private function mouseKeyDown(param1:KeyboardEvent) : void
      {
         if(this._lock)
         {
            return;
         }
         if(Boolean(this._dicMonitorKey[param1.keyCode]) && !this._dic[param1.keyCode])
         {
            this._dic[param1.keyCode] = true;
            this.resetKeyStatus();
         }
      }
      
      private function mouseKeyUp(param1:KeyboardEvent) : void
      {
         if(this._dicMonitorKey[param1.keyCode])
         {
            this._dic[param1.keyCode] = false;
            this.resetKeyStatus();
         }
      }
      
      public function clear() : void
      {
         this._dic = null;
         if(this.stg)
         {
            this.stg.removeEventListener(KeyboardEvent.KEY_UP,this.mouseKeyUp);
            this.stg.removeEventListener(KeyboardEvent.KEY_DOWN,this.mouseKeyDown);
            this.stg.removeEventListener(Event.ACTIVATE,this.resetKey);
            this.stg.removeEventListener(Event.DEACTIVATE,this.resetKey);
         }
         SceneVars.scene.removeEventListener(MouseEvent.MOUSE_DOWN,this.mouseDonw_Map);
         SceneVars.scene.removeEventListener(MouseEvent.MOUSE_UP,this.mouseUp_Map);
         SceneVars.scene.removeEventListener(MouseEvent.ROLL_OUT,this.mouseUp_Map);
         this.stg = null;
      }
   }
}

