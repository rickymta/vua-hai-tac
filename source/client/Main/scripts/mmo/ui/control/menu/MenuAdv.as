package mmo.ui.control.menu
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.list.List;
   import mmo.ui.event.ListEvent;
   import mmo.ui.event.MenuEvent;
   
   public class MenuAdv extends UISprite
   {
      
      private var list:List;
      
      private var bgSkin:UISkin;
      
      private var itemW:int;
      
      private var itemH:int;
      
      private var hgap:int;
      
      public var offsetX:int = -5;
      
      public var offsetY:int = -5;
      
      private var _innerX:int = 10;
      
      private var _innerY:int = 10;
      
      private var source:DisplayObject;
      
      public function MenuAdv(param1:int, param2:int = 22, param3:int = 0, param4:UISkin = null)
      {
         super();
         this.bgSkin = param4 || UIManager.getUISkin("pane_tips");
         addChild(this.bgSkin);
         this.itemW = param1;
         this.itemH = param2;
         this.hgap = param3;
         this.list = new List(param1,param2,null,param3);
         addChild(this.list);
         this.list.x = this._innerX;
         this.list.y = this._innerY;
         this.list.canSelected = false;
         this.list.addEventListener(ListEvent.clickItem,this.clickItem);
         this.addEventListener(MouseEvent.CLICK,this.stopEvent);
      }
      
      private function stopEvent(param1:Event) : void
      {
         param1.stopPropagation();
      }
      
      private function clickStg(param1:Event) : void
      {
         var _loc2_:DisplayObject = this.source;
         this.source = null;
         if(param1.target == _loc2_ || _loc2_ is DisplayObjectContainer && DisplayObjectContainer(_loc2_).contains(param1.target as DisplayObject))
         {
            return;
         }
         this.hide();
      }
      
      private function showHandler() : void
      {
         Core.stg.addEventListener(MouseEvent.CLICK,this.clickStg);
      }
      
      public function set innerX(param1:int) : void
      {
         this._innerX = param1;
         this.list.x = param1;
         updateUI();
      }
      
      public function set innerY(param1:int) : void
      {
         this._innerY = param1;
         this.list.y = param1;
         updateUI();
      }
      
      public function show(param1:DisplayObject) : void
      {
         var _loc2_:Point = param1.localToGlobal(new Point(param1.mouseX,param1.mouseY));
         this.x = _loc2_.x + this.offsetX;
         this.y = _loc2_.y + this.offsetY;
         UISprite.stg.addChild(this);
         this.showHandler();
         this.source = param1;
      }
      
      public function hide() : void
      {
         this.parent && this.parent.removeChild(this);
         Core.stg.removeEventListener(MouseEvent.CLICK,this.clickStg);
      }
      
      private function clickItem(param1:ListEvent) : void
      {
         this.hide();
         this.dispatchEvent(new MenuEvent(MenuEvent.selected_Item,param1.data));
      }
      
      public function bind(param1:Array, param2:ClassFactory = null) : void
      {
         this.list.bind(param1,param2 || new ClassFactory(MenuItemRender));
         this.updateUI();
      }
      
      override protected function updateDisplay() : void
      {
         var _loc1_:int = this.list.dataSource.length * this.itemH + this.list.dataSource.length * this.hgap - this.hgap + this._innerY * 2;
         var _loc2_:int = this.itemW + this._innerX * 2;
         this.bgSkin.setSize(_loc2_,_loc1_);
      }
      
      override public function dispose() : void
      {
         this.source = null;
         this.hide();
         super.dispose();
      }
   }
}

