package game.modules.town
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
   
   public class FPSInfoPanel extends Sprite
   {
      
      private static var instance:FPSInfoPanel;
      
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
      
      private var content:TextField;
      
      private var tfDelay:int = 0;
      
      private var skinsChanged:int = 0;
      
      public function FPSInfoPanel()
      {
         super();
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.addEventListener(Event.ADDED_TO_STAGE,this.run);
      }
      
      public static function get curPanel() : FPSInfoPanel
      {
         return instance;
      }
      
      public function set contentTxt(param1:String) : void
      {
         if(this.content)
         {
            this.content.text = param1;
         }
      }
      
      private function run(param1:Event) : void
      {
         if(instance == null)
         {
            instance = this;
            this.fps = new TextField();
            this.mem = new TextField();
            this.content = new TextField();
            this.content.wordWrap = true;
            this.content.multiline = true;
            this.content.width = 70;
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
            this.content.defaultTextFormat = new TextFormat("Tahoma",10,13421568);
            this.content.autoSize = TextFieldAutoSize.LEFT;
            addChild(this.content);
            this.content.y = this.mem.y + this.mem.height - 4;
            this.content.x = this.mem.x;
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

