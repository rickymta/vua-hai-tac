package cardLucky.view.mc
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.ICanDragable;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class DragIcon extends UISprite implements IDropable, ICanDragable
   {
      
      public static const STARTDRAG:String = "cardLucky.view.mc.startDrag";
      
      public static const STOPDRAG:String = "cardLucky.view.mc.stopDrag";
      
      private var _content:DisplayObject;
      
      private var _url:String;
      
      private var _id:int;
      
      private var _overSkin:UISkin;
      
      private var _showString:Object;
      
      private var _tooltipClass:Class;
      
      private var _canDrag:Boolean;
      
      private var _canReceiveDrag:Boolean;
      
      public var dealDropFun:Function;
      
      public function DragIcon(param1:UISkin = null)
      {
         super();
         var _loc2_:UISkin = param1 ? param1 : UIManager.getUISkin("formation_bg");
         _loc2_.width = 48;
         _loc2_.height = 48;
         this.addChild(_loc2_);
         this._overSkin = UIManager.getUISkin("focus_general");
         this._overSkin.width = 48;
         this._overSkin.height = 48;
         this._overSkin.visible = false;
         this.addChild(this._overSkin);
         this.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
      }
      
      private function onRollOverHandler(param1:MouseEvent) : void
      {
         this._overSkin.visible = true;
      }
      
      private function onRollOutHandler(param1:MouseEvent) : void
      {
         this._overSkin.visible = false;
      }
      
      private function mouseDownHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         removeEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
         this._canDrag && addEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler);
         this.addEventListener(MouseEvent.MOUSE_UP,this.mouseUpHandler);
      }
      
      private function mouseUpHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler);
         removeEventListener(MouseEvent.MOUSE_UP,this.mouseUpHandler);
         this._canDrag && addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
      }
      
      private function mouseMoveHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(!param1.buttonDown)
         {
            removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler);
            this._canDrag && addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
            return;
         }
         removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler);
         removeEventListener(MouseEvent.MOUSE_UP,this.mouseUpHandler);
         if(!this._canDrag)
         {
            return;
         }
         if(this._id == 0)
         {
            return;
         }
         this.addFilters();
         var _loc2_:DragSprite = this.createDragSp();
         DragManager.dragBase.addChild(_loc2_);
         DragManager.setDefaultDropHandler(this.setDefaultDropHandler);
         DragManager.setDefaultOverHandler(this.setDefaultOverHandler);
         DragManager.startDrag(_loc2_);
         dispatchEvent(new Event(STARTDRAG));
      }
      
      public function setData(param1:*, param2:Boolean = false, param3:Boolean = false) : void
      {
         var data:* = param1;
         var canDrag:Boolean = param2;
         var canReceiveDrag:Boolean = param3;
         this._canDrag = canDrag;
         this._canReceiveDrag = canReceiveDrag;
         this.clear();
         if(data is String)
         {
            this._url = data;
            if(Core.dataLib.chkData(data.toString()))
            {
               this.setData(Core.dataLib.getImg(data.toString()),this._canDrag,this._canReceiveDrag);
            }
            else
            {
               Core.dataLib.load([data.toString()],function():void
               {
                  setData(Core.dataLib.getImg(data.toString()),_canDrag,_canReceiveDrag);
               });
            }
         }
         else if(data is BitmapData)
         {
            this.setData(new Bitmap(data),this._canDrag,this._canReceiveDrag);
         }
         else if(data is DisplayObject)
         {
            this._content = addChild(data);
         }
         if(this._canDrag)
         {
            this.buttonMode = true;
            !hasEventListener(MouseEvent.MOUSE_DOWN) && this.addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
         }
      }
      
      public function enableMouseOver(param1:Boolean) : void
      {
         if(param1)
         {
            this.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHandler);
            this.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHandler);
         }
      }
      
      protected function setDefaultOverHandler() : void
      {
      }
      
      protected function setDefaultDropHandler() : void
      {
         if(this._canReceiveDrag)
         {
            this._id = 0;
            this.setData(null,true,true);
         }
      }
      
      private function createDragSp() : DragSprite
      {
         var _loc1_:DragSprite = new DragSprite();
         var _loc2_:Bitmap = new Bitmap(Bitmap(DisplayObject(this._content)).bitmapData.clone());
         _loc1_.sourceSp = this;
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         _loc1_.addChild(_loc2_);
         _loc1_.x = Core.mainView.mouseX;
         _loc1_.y = Core.mainView.mouseY;
         return _loc1_;
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:DragIcon = null;
         var _loc5_:DragIcon = null;
         switch(param1)
         {
            case DragManager.DROP:
               if(param2.sourceSp == this)
               {
                  this.removeFilters();
                  addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
                  param2.dragOver();
                  return;
               }
               _loc4_ = param2.sourceSp as DragIcon;
               _loc5_ = param3 as DragIcon;
               this.dealDropFun && this.dealDropFun(_loc4_,_loc5_);
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      private function dealDropItem(param1:DragIcon, param2:DragIcon) : void
      {
         if(this._canReceiveDrag)
         {
            param2.clear();
            param2.id = param1.id;
            param2.setData(param1.clone(),true,true);
         }
      }
      
      private function addFilters() : void
      {
         this._content.filters = [FilterLib.enbaleFilter];
      }
      
      protected function removeFilters() : void
      {
         this._content.filters = [];
      }
      
      public function getData() : Object
      {
         return this._content;
      }
      
      public function dragOver() : void
      {
         this.removeFilters();
         addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDownHandler);
         dispatchEvent(new Event(STOPDRAG));
      }
      
      public function clear() : void
      {
         if(this._content is MovieClip)
         {
            MovieClip(this._content).stop();
         }
         this._content && this._content.parent && removeChild(this._content);
      }
      
      override public function dispose() : void
      {
         this.clear();
         super.dispose();
         this._tooltipClass = null;
         this._showString = null;
      }
      
      public function clone() : Bitmap
      {
         if(!this._content)
         {
            return null;
         }
         return new Bitmap((this._content as Bitmap).bitmapData.clone());
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1 <= 0 ? 0 : param1;
      }
   }
}

