package mmo.ui.control.slot
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.group.HeroData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.ICanDragable;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.HeroInfoMC;
   
   public class PersonSlot extends UISprite implements IDropable, ICanDragable
   {
      
      public static const STARTDRAG:String = "startDrag";
      
      public static const STOPDRAG:String = "stopDrag";
      
      protected var _slotbg:UISkin;
      
      protected var _itemSp:Icon;
      
      protected var overbg:UISkin;
      
      protected var selectedbg:UISkin;
      
      protected var _enable:Boolean;
      
      private var _hero:HeroData;
      
      private var _type:String;
      
      protected var _receiveDrag:Boolean = true;
      
      private var _iconLoaded:Boolean = false;
      
      private var _showOverBg:Boolean;
      
      private var _showInfo:Boolean;
      
      private var dragable:Boolean;
      
      public function PersonSlot(param1:String = "", param2:UISkin = null)
      {
         super();
         buttonMode = true;
         this._type = param1;
         this._slotbg = param2 ? param2 : UIManager.getUISkin("formation_bg");
         addChild(this._slotbg);
         this.overbg = UIManager.getUISkin("focus_general");
         this.overbg.setSize(50,50);
         this.overbg.visible = false;
         addChild(this.overbg);
         this._showOverBg = true;
         this.selectedbg = UIManager.getUISkin("selected_general");
         this.selectedbg.x = -4;
         this.selectedbg.y = -4;
         this.selectedbg.setSize(58,58);
         this._itemSp = new Icon();
         this._itemSp.setMask(50,50);
         addChild(this._itemSp);
         this.doubleClickEnabled = this._itemSp.doubleClickEnabled = true;
      }
      
      public function set enable(param1:Boolean) : void
      {
         this._enable = param1;
      }
      
      public function set showOverBg(param1:Boolean) : void
      {
         this._showOverBg = param1;
      }
      
      protected function rollHandler(param1:MouseEvent) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:String = null;
         if(!this._hero)
         {
            return;
         }
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               _loc2_ = HeroDataUtil.indexHeroNameColor(this._hero.htid);
               _loc3_ = MessageReceive.parseColor(_loc2_);
               !this._showInfo && setToolTip("<font color=\'" + _loc3_ + "\'>Lv." + this._hero.level + this._hero.name + "</font>",UISprite.RIGHT_MIDDLE);
               this._showOverBg && (this.overbg.visible = true);
               this._showInfo && HeroInfoMC.setContent(this._hero as HeroDetailData);
               this._showInfo && HeroInfoMC.show(this.localToGlobal(new Point(this.width,0)),this.width);
               break;
            case MouseEvent.ROLL_OUT:
               this._showInfo && HeroInfoMC.hide();
               this._showOverBg && (this.overbg.visible = false);
         }
      }
      
      public function setItem(param1:HeroData, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         var hero:HeroData = param1;
         var dragable:Boolean = param2;
         var receiveDrag:Boolean = param3;
         var showInfo:Boolean = param4;
         this._receiveDrag = receiveDrag;
         this.dragable = dragable;
         this._showInfo = showInfo;
         if(hero != null)
         {
            this._hero = hero;
            this._iconLoaded = false;
            this._itemSp.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(hero.htid)),function():void
            {
               _iconLoaded = true;
            });
            if(dragable)
            {
               addEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
            }
            else
            {
               removeEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
            }
            addEventListener(MouseEvent.ROLL_OVER,this.rollHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollHandler);
            addEventListener(MouseEvent.DOUBLE_CLICK,this.doubleClickHandler);
            !this._showInfo && setToolTip("Lv." + this._hero.level + this._hero.name,UISprite.RIGHT_MIDDLE);
            this._showInfo && unSetToolTip();
         }
         else
         {
            removeEventListener(MouseEvent.DOUBLE_CLICK,this.doubleClickHandler);
         }
      }
      
      private function doubleClickHandler(param1:MouseEvent) : void
      {
         this._hero && dispatchEvent(new DataEvent("underHeroFormation",true,false,this._hero.hid.toString()));
      }
      
      public function clearInfo() : void
      {
         this._itemSp.clear();
         this._hero = null;
         unSetToolTip();
         this._showInfo && HeroInfoMC.hide();
         this._showOverBg && (this.overbg.visible = false);
         hasEventListener(MouseEvent.MOUSE_DOWN) && removeEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
      }
      
      private function down_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(!this._iconLoaded)
         {
            return;
         }
         removeEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
         this.dragable && addEventListener(MouseEvent.MOUSE_MOVE,this.move_Handler);
         addEventListener(MouseEvent.MOUSE_UP,this.up_Handler);
      }
      
      private function move_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(!param1.buttonDown)
         {
            removeEventListener(MouseEvent.MOUSE_MOVE,this.move_Handler);
            this.dragable && addEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
            return;
         }
         removeEventListener(MouseEvent.MOUSE_MOVE,this.move_Handler);
         removeEventListener(MouseEvent.MOUSE_UP,this.up_Handler);
         if(!this.dragable)
         {
            return;
         }
         this.addFilters();
         if(this._itemSp.numChildren < 2)
         {
            return;
         }
         var _loc2_:DragSprite = this.createDragSp();
         DragManager.dragBase.addChild(_loc2_);
         DragManager.setDefaultDropHandler(this.setDefaultDropHandler);
         DragManager.setDefaultOverHandler(this.setDefaultOverHandler);
         DragManager.startDrag(_loc2_);
         dispatchEvent(new Event(STARTDRAG));
      }
      
      private function up_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         removeEventListener(MouseEvent.MOUSE_MOVE,this.move_Handler);
         removeEventListener(MouseEvent.MOUSE_UP,this.up_Handler);
         this.dragable && addEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
      }
      
      protected function setDefaultOverHandler() : void
      {
      }
      
      protected function setDefaultDropHandler() : void
      {
         var _loc1_:Object = DragManager.dragTarget.sourceSp.getData();
         if(_loc1_.type == DragSourceTypeLib.FORMATION_BENCH)
         {
            dispatchEvent(new DataEvent("underFormatHeroFormation",true,false,HeroData(_loc1_.hero).hid.toString()));
         }
      }
      
      private function createDragSp() : DragSprite
      {
         var _loc1_:DragSprite = new DragSprite();
         var _loc2_:Bitmap = new Bitmap(Bitmap(this._itemSp.getChildAt(1)).bitmapData.clone());
         _loc1_.sourceSp = this;
         _loc1_.data = this._type;
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         _loc1_.addChild(_loc2_);
         _loc1_.x = Core.mainView.mouseX;
         _loc1_.y = Core.mainView.mouseY;
         return _loc1_;
      }
      
      override public function get width() : Number
      {
         return this._slotbg.width;
      }
      
      override public function get height() : Number
      {
         return this._slotbg.height;
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:PersonSlotItem = null;
         switch(param1)
         {
            case DragManager.DROP:
               if(this._enable && this._receiveDrag)
               {
                  _loc4_ = param2.sourceSp.getData() as PersonSlotItem;
                  if(_loc4_.type == DragSourceTypeLib.FORMATION_HERO_LAYOUT)
                  {
                     if(_loc4_.type == this.getData().type)
                     {
                        dispatchEvent(new DataEvent("updateHeroFormation",true,false,DisplayObject(param2.sourceSp).name));
                     }
                     else if(this.getData().type == DragSourceTypeLib.FORMATION_BENCH)
                     {
                        dispatchEvent(new DataEvent("addHero",false,false,_loc4_.hero.hid.toString()));
                     }
                     else
                     {
                        dispatchEvent(new DataEvent("underHeroFormation",true,false,_loc4_.hero.hid.toString()));
                     }
                  }
                  else if(_loc4_.type == DragSourceTypeLib.FORMATION_HEROLIST)
                  {
                     if(this.getData().type == DragSourceTypeLib.FORMATION_BENCH)
                     {
                        dispatchEvent(new DataEvent("addHeroFormat",false,false,_loc4_.hero.hid.toString()));
                     }
                     else
                     {
                        dispatchEvent(new DataEvent("addHero",false,false,_loc4_.hero.hid.toString()));
                     }
                  }
                  else if(_loc4_.type == DragSourceTypeLib.FORMATION_TOWER_FIGHT_NPC)
                  {
                     dispatchEvent(new DataEvent("addNPCHero",false,false,_loc4_.hero.htid.toString()));
                  }
                  else if(_loc4_.type == DragSourceTypeLib.FORMATION_BENCH)
                  {
                     if(this.getData().type == DragSourceTypeLib.FORMATION_HERO_LAYOUT)
                     {
                        dispatchEvent(new DataEvent("addHero",true,false,_loc4_.hero.hid.toString()));
                     }
                     dispatchEvent(new DataEvent("delHeroBench",true,false,_loc4_.hero.hid.toString()));
                  }
                  else if(_loc4_.type == DragSourceTypeLib.EXPEDITIONWORLDFORMAT)
                  {
                  }
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      public function dragOver() : void
      {
         this.removeFilters();
         dispatchEvent(new Event(STOPDRAG));
         addEventListener(MouseEvent.MOUSE_DOWN,this.down_Handler);
      }
      
      private function addFilters() : void
      {
         this._itemSp.filters = [FilterLib.enbaleFilter];
      }
      
      private function removeFilters() : void
      {
         this._itemSp.filters = [];
      }
      
      public function getData() : Object
      {
         return new PersonSlotItem(this._type,this._hero);
      }
      
      override public function set filters(param1:Array) : void
      {
         super.filters = [];
         if(param1[0] == null)
         {
            this.selectedbg.parent && removeChild(this.selectedbg);
         }
         else if(param1[0] == FilterLib.glow_inner_0xFF9900)
         {
            this.selectedbg.parent || addChild(this.selectedbg);
         }
      }
   }
}

