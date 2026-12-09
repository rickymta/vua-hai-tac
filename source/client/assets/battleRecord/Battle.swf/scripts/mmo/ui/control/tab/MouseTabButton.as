package mmo.ui.control.tab
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   
   public class MouseTabButton extends TabButton implements IDropable
   {
      
      private var _dropEffect:Boolean;
      
      private var _overEffect:Boolean;
      
      private var _normalFormat:TextFormat;
      
      private var _downFormat:TextFormat;
      
      public function MouseTabButton(param1:String = "", param2:Boolean = false, param3:Boolean = false, param4:Vector.<UISkin> = null, param5:String = null)
      {
         super(param1,param4 ? param4 : UIManager.getMultiUISkin("button2"),param5);
         this._dropEffect = param2;
         this._overEffect = param3;
         this._textLabel.filters = [FilterLib.glow_0x272727];
      }
      
      public function setStateFormat(param1:TextFormat, param2:TextFormat) : void
      {
         this._normalFormat = param1;
         this._downFormat = param2;
         this.textFormat = this._normalFormat;
      }
      
      public function setSkins(param1:Vector.<UISkin>) : void
      {
         this.skinArr = param1;
         this.skin.bitmapData = param1[0].bitmapData;
         if(Boolean($defaultWidth) && Boolean($defaultHeight))
         {
            setSize($defaultWidth,$defaultHeight);
         }
         else
         {
            this.width = width;
         }
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         if(!DragManager.isDraging())
         {
            return;
         }
         switch(param1)
         {
            case DragManager.OVER:
               if(this._overEffect)
               {
                  dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               }
               break;
            case DragManager.DROP:
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override protected function turnOn(param1:Boolean = true) : void
      {
         super.turnOn(param1);
         this._downFormat && (this.textFormat = this._downFormat);
      }
      
      override protected function turnOff(param1:Boolean = true) : void
      {
         super.turnOff(param1);
         this._normalFormat && (this.textFormat = this._normalFormat);
      }
   }
}

