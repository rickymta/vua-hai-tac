package mmo.ui.control.menu
{
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import game.manager.UIManager;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.ClickOutEventUISprite;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.comboBox.CmbRender;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.event.ListEvent;
   
   public class Menu extends ClickOutEventUISprite
   {
      
      private static var _instanceMenu:Menu;
      
      private static var _list:List;
      
      private static var _listChangeListener:Function;
      
      private static var _labelField:String;
      
      private static var _childField:String;
      
      private static var _parentObj:DisplayObjectContainer;
      
      private static var _active:Boolean;
      
      private static var _rowHeight:uint;
      
      private static var _hgap:int;
      
      private static var childMap:Array;
      
      public var _bgSkin:UISkin;
      
      public function Menu()
      {
         super();
         this._bgSkin = UIManager.getUISkin("menu_bg");
         addChild(this._bgSkin);
         this.addEventListener(ClickOutEventUISprite.CLICK_OUT_SIDE,this.onClickOutSide);
      }
      
      public static function get active() : Boolean
      {
         return _active;
      }
      
      public static function setBase(param1:DisplayObjectContainer) : void
      {
         _parentObj = param1;
      }
      
      public static function show(param1:Number, param2:Number, param3:Array) : void
      {
         _active = true;
         if(Boolean(_instanceMenu) && Boolean(_instanceMenu.parent))
         {
            _instanceMenu.parent.removeChild(_instanceMenu);
         }
         _instanceMenu.bind(param3);
         _parentObj.addChild(_instanceMenu);
         _instanceMenu.x = param1;
         _instanceMenu.y = param2;
         if(param2 + _instanceMenu.height > _instanceMenu.stage.stageHeight)
         {
            _instanceMenu.y = param2 - _instanceMenu.height;
         }
         else if(param1 + _instanceMenu.width > _instanceMenu.stage.stageWidth)
         {
            _instanceMenu.x = param1 - _instanceMenu.width - 50;
         }
      }
      
      public static function hide() : void
      {
         var _loc1_:UISprite = null;
         if(!childMap)
         {
            return;
         }
         _active = false;
         childMap.shift();
         while(childMap.length > 0)
         {
            _loc1_ = childMap.shift();
            if(_loc1_)
            {
               _loc1_.dispose();
               _loc1_.parent && _loc1_.parent.removeChild(_loc1_);
               _loc1_ = null;
            }
         }
         childMap = null;
         if(Boolean(_instanceMenu) && Boolean(_instanceMenu.parent))
         {
            _list && _list.dispose();
            _list && _list.parent && _instanceMenu.removeChild(_list);
            _list = null;
            if(_instanceMenu.hasEventListener(ListEvent.selected_Change))
            {
               _instanceMenu.removeEventListener(ListEvent.selected_Change,_listChangeListener);
            }
            _instanceMenu.parent.removeChild(_instanceMenu);
         }
      }
      
      public static function createMenu(param1:uint = 40, param2:uint = 22, param3:uint = 0, param4:String = "label", param5:String = "child") : Menu
      {
         _labelField = param4;
         _childField = param5;
         _rowHeight = param2;
         _hgap = param3;
         childMap = [];
         _instanceMenu = _instanceMenu || new Menu();
         _instanceMenu.tabEnabled = false;
         childMap.push(_instanceMenu);
         var _loc6_:ClassFactory = new ClassFactory(CmbRender);
         _loc6_.properties = {"labelField":param4};
         _list = new List(param1,param2,_loc6_,param3);
         _instanceMenu.addChild(_list);
         _list.addEventListener(ListEvent.selected_Change,selectChange_Handler);
         return _instanceMenu;
      }
      
      private static function selectChange_Handler(param1:ListEvent) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:List = null;
         var _loc4_:UISprite = null;
         var _loc5_:Number = NaN;
         var _loc6_:UISkin = null;
         param1.stopImmediatePropagation();
         if(param1.data[_childField])
         {
            _loc2_ = 0;
            _loc3_ = List(param1.currentTarget);
            while(!UISprite(childMap[_loc2_]).contains(_loc3_))
            {
               _loc2_++;
            }
            if(!childMap[_loc2_ + 1])
            {
               childMap.push(createChildMenu());
               _loc4_ = childMap[_loc2_ + 1];
               _loc4_.x = _instanceMenu.width;
            }
            _loc4_ = childMap[_loc2_ + 1];
            _loc5_ = getListWidth(param1.data[_childField]);
            List(_loc4_.getChildAt(1)).bind(param1.data[_childField]);
            List(_loc4_.getChildAt(1)).setSize(_loc5_,List(_loc4_.getChildAt(1)).height);
            _loc6_ = _loc4_.getChildAt(0) as UISkin;
            _loc6_.setSize(_loc5_ + 6,param1.data[_childField].length * _rowHeight);
            _loc4_.y = _list.selectedIndex * (_rowHeight + _hgap);
            _loc4_.parent || childMap[_loc2_].addChild(_loc4_);
            return;
         }
         _instanceMenu.dispatchEvent(param1);
      }
      
      private static function getListWidth(param1:Array) : Number
      {
         var _loc3_:Object = null;
         var _loc4_:Label = null;
         var _loc5_:Number = NaN;
         var _loc2_:String = "";
         for each(_loc3_ in param1)
         {
            _loc5_ = String(_loc3_[_labelField]).length;
            if(_loc2_.length < _loc5_)
            {
               _loc2_ = String(_loc3_[_labelField]);
            }
         }
         _loc4_ = new Label(_loc2_);
         return _loc4_.width;
      }
      
      private static function createChildMenu() : UISprite
      {
         var _loc1_:UISprite = new UISprite();
         var _loc2_:ClassFactory = new ClassFactory(CmbRender);
         _loc2_.properties = {"labelField":_labelField};
         _loc1_.isLive = false;
         var _loc3_:List = new List(_list.width,_rowHeight,_loc2_,_hgap);
         _loc3_.addEventListener(ListEvent.selected_Change,selectChange_Handler);
         _loc1_.addChild(UIManager.getUISkin("menu_bg"));
         _loc1_.addChild(_loc3_);
         return _loc1_;
      }
      
      private function onClickOutSide(param1:Event) : void
      {
         hide();
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         if(param1 == ListEvent.selected_Change)
         {
            if(hasEventListener(ListEvent.selected_Change))
            {
               removeEventListener(ListEvent.selected_Change,_listChangeListener);
            }
            _listChangeListener = param2;
         }
         super.addEventListener(param1,param2,param3,param4,param5);
      }
      
      private function updateBG(param1:uint, param2:uint) : void
      {
         this._bgSkin.setSize(param1 + 10,param2);
      }
      
      public function bind(param1:Array, param2:ClassFactory = null) : void
      {
         _list.bind(param1,param2);
         _list.setSize(getListWidth(param1),_list.height);
         this.updateBG(_list.width,param1.length * (_rowHeight + _hgap));
      }
   }
}

