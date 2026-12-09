package mmo.utils
{
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.system.System;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.getTimer;
   
   public class FPS extends Sprite
   {
      
      private static var instance:FPS;
      
      private static const maxMemory:uint = 41943000;
      
      private static const diagramWidth:uint = 60;
      
      private static const tfDelayMax:int = 10;
      
      private static const diagramHeight:uint = 40;
      
      private var currentY:int;
      
      private var diagramTimer:int;
      
      private var tfTimer:int;
      
      private var mem:TextField;
      
      private var diagram:BitmapData;
      
      private var skins:int = -1;
      
      private var fps:TextField;
      
      private var tfDelay:int = 0;
      
      private var skinsChanged:int = 0;
      
      public function FPS()
      {
         super();
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.addEventListener(Event.ADDED_TO_STAGE,this.run);
      }
      
      private function run(param1:Event) : void
      {
         this.fps = new TextField();
         this.mem = new TextField();
         if(instance == null)
         {
            mouseEnabled = false;
            mouseChildren = false;
            this.fps.defaultTextFormat = new TextFormat("Tahoma",10,13421772);
            this.fps.autoSize = TextFieldAutoSize.LEFT;
            this.fps.text = "FPS: " + Number(stage.frameRate).toFixed(2);
            this.fps.selectable = false;
            this.fps.x = -diagramWidth - 2;
            addChild(this.fps);
            this.mem.defaultTextFormat = new TextFormat("Tahoma",10,13421568);
            this.mem.autoSize = TextFieldAutoSize.LEFT;
            this.mem.text = "MEM: " + this.bytesToString(System.totalMemory);
            this.mem.selectable = false;
            this.mem.x = -diagramWidth - 2;
            this.mem.y = 10;
            addChild(this.mem);
            this.currentY = 20;
            addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
            this.stage.addEventListener(Event.RESIZE,this.onResize);
            this.onResize();
            this.diagramTimer = getTimer();
            this.tfTimer = getTimer();
            this.opaqueBackground = 0;
         }
      }
      
      private function bytesToString(param1:uint) : String
      {
         var _loc2_:String = null;
         if(param1 < 1024)
         {
            _loc2_ = String(param1) + "b";
         }
         else if(param1 < 10240)
         {
            _loc2_ = Number(param1 / 1024).toFixed(2) + "kb";
         }
         else if(param1 < 102400)
         {
            _loc2_ = Number(param1 / 1024).toFixed(1) + "kb";
         }
         else if(param1 < 1048576)
         {
            _loc2_ = Math.round(param1 / 1024) + "kb";
         }
         else if(param1 < 10485760)
         {
            _loc2_ = Number(param1 / 1048576).toFixed(2) + "mb";
         }
         else if(param1 < 104857600)
         {
            _loc2_ = Number(param1 / 1048576).toFixed(1) + "mb";
         }
         else
         {
            _loc2_ = Math.round(param1 / 1048576) + "mb";
         }
         return _loc2_;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         ++this.tfDelay;
         if(this.tfDelay >= tfDelayMax)
         {
            this.tfDelay = 0;
            this.fps.text = "FPS: " + Number(1000 * tfDelayMax / (getTimer() - this.tfTimer)).toFixed(2);
            this.tfTimer = getTimer();
         }
         this.mem.text = "MEM: " + this.bytesToString(System.totalMemory);
      }
      
      private function onResize(param1:Event = null) : void
      {
         var _loc2_:Point = parent.globalToLocal(new Point(65,110));
         x = _loc2_.x;
         y = _loc2_.y;
      }
   }
}

