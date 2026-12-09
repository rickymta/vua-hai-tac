package game.modules.task.view.com
{
   import flash.display.Bitmap;
   import flash.display.Shape;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.AssetManager;
   import game.modules.task.model.CmdData;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TaskCmdBtn extends UISprite
   {
      
      public var cmdId:int;
      
      private var offset:int = 1;
      
      private var lbl:Label;
      
      private var img:Bitmap;
      
      private var imgOffset:int;
      
      public var cmdData:CmdData;
      
      public var bg:Bitmap;
      
      private var bgshape:Shape;
      
      public function TaskCmdBtn(param1:String, param2:int = 0, param3:int = 16759090)
      {
         super();
         this.mouseEnabled = true;
         this.mouseChildren = false;
         this.buttonMode = true;
         this.bg = new Bitmap(AssetManager.getGlobal_ImgData("npcDialogSelect"));
         this.bgshape = new Shape();
         addChild(this.bgshape);
         this.bgshape.graphics.beginFill(0,0);
         this.bgshape.graphics.drawRect(0,0,1,1);
         this.bgshape.graphics.endFill();
         this.bgshape.y = 2;
         this.img = AssetManager.getImg("linkdir");
         addChild(this.img);
         this.img.y = 4;
         this.lbl = new Label(param1,new TextFormat("宋体",12,param3),[FilterLib.glow_0x272727]);
         addChild(this.lbl);
         this.lbl.y = 2;
         this.lbl.x = 17;
         this.cmdId = this.cmdId;
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown);
         this.addEventListener(MouseEvent.MOUSE_UP,this.mouseUp);
         this.addEventListener(MouseEvent.ROLL_OUT,this.outEvent);
         this.addEventListener(MouseEvent.ROLL_OVER,this.overEvent);
      }
      
      public function setBgWidht(param1:Number) : void
      {
         this.bgshape.width = param1;
         this.bgshape.height = this.lbl.height;
      }
      
      private function overEvent(param1:Event) : void
      {
         addChildAt(this.bg,0);
         this.bg.x = -5;
      }
      
      private function outEvent(param1:Event) : void
      {
         if(this.contains(this.bg))
         {
            removeChild(this.bg);
         }
         this.mouseUp(null);
      }
      
      public function set htmlText(param1:String) : void
      {
         this.lbl.htmlText = param1;
         this.lbl.width = 282;
      }
      
      private function mouseDown(param1:MouseEvent) : void
      {
         this.lbl.y += this.offset;
         this.lbl.x += this.offset;
         if(!this.img)
         {
            return;
         }
         this.img.x += this.offset;
         this.img.y += this.offset;
      }
      
      private function mouseUp(param1:MouseEvent) : void
      {
         this.lbl.y = 2;
         this.lbl.x = 17;
         if(!this.img)
         {
            return;
         }
         this.img.x = this.imgOffset;
         this.img.y = 4;
      }
   }
}

