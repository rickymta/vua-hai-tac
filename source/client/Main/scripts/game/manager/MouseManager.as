package game.manager
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.ui.Mouse;
   import mmo.Core;
   
   public class MouseManager extends EventDispatcher
   {
      
      private static var _ins:MouseManager;
      
      public static const state_none:String = "mousestate_none";
      
      public static const state_talk:String = "mousestate_talk";
      
      public static const state_drag:String = "mousestate_drag";
      
      public static const state_dig:String = "mousestate_dig";
      
      public static const state_explosion:String = "mousestate_explosion";
      
      private var mouseContainer:Sprite;
      
      private var content:Sprite;
      
      private var curState:String;
      
      private var stg:Stage;
      
      public function MouseManager()
      {
         super();
         this.mouseContainer = new Sprite();
         this.mouseContainer.mouseChildren = false;
         this.mouseContainer.mouseEnabled = false;
         this.content = new Sprite();
         this.mouseContainer.addChild(this.content);
         this.curState = state_none;
         this.stg = Core.stg;
      }
      
      public static function get ins() : MouseManager
      {
         if(!_ins)
         {
            _ins = new MouseManager();
         }
         return _ins;
      }
      
      public function init(param1:Stage) : void
      {
         this.stg = param1;
      }
      
      public function setState(param1:String) : void
      {
         if(param1 == this.curState)
         {
            return;
         }
         if(this.curState != state_none)
         {
            this.clearMouseContent();
         }
         this.curState = param1;
         if(this.curState != state_none)
         {
            this.content.addChild(AssetManager.getMc(this.curState));
         }
         this.checkDisplay();
      }
      
      public function getState() : String
      {
         return this.curState;
      }
      
      private function checkDisplay() : void
      {
         if(this.mouseContainer.numChildren > 1)
         {
            this.content.visible = false;
            this.startMouse();
         }
         else if(this.curState != state_none)
         {
            this.content.visible = true;
            this.startMouse();
         }
         else
         {
            this.stopMouse();
         }
      }
      
      private function clearMouseContent() : void
      {
         var _loc1_:DisplayObject = null;
         while(this.content.numChildren)
         {
            _loc1_ = this.content.removeChildAt(0);
            if(_loc1_ is MovieClip)
            {
               MovieClip(_loc1_).stop();
            }
         }
      }
      
      private function clearMouseObj() : void
      {
         while(this.mouseContainer.numChildren > 1)
         {
            this.mouseContainer.removeChildAt(1);
         }
      }
      
      public function showMouse(param1:DisplayObject) : void
      {
         this.clearMouseObj();
         if(param1)
         {
            this.mouseContainer.addChild(param1);
         }
         this.checkDisplay();
      }
      
      private function startMouse() : void
      {
         Mouse.hide();
         this.stg.addEventListener(MouseEvent.MOUSE_MOVE,this.mouseMove);
         this.stg.addChild(this.mouseContainer);
         this.mouseMove(null);
      }
      
      private function stopMouse() : void
      {
         this.stg.removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMove);
         this.mouseContainer.parent && this.mouseContainer.parent.removeChild(this.mouseContainer);
         Mouse.show();
      }
      
      private function mouseMove(param1:Event) : void
      {
         this.mouseContainer.x = this.stg.mouseX;
         this.mouseContainer.y = this.stg.mouseY;
      }
      
      public function hideMouse() : void
      {
         this.curState = state_none;
         this.clearMouseObj();
         this.clearMouseContent();
         this.mouseContainer.parent && this.mouseContainer.parent.removeChild(this.mouseContainer);
         Mouse.show();
      }
   }
}

