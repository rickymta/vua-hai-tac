package game.modules.user.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroEquipmens;
   import game.data.group.TreasureSuitProperty;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IElementInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Treasure;
   import game.modules.user.event.HeroesInfoPanelSlotEvent;
   import game.modules.user.mediator.HeroPropertyOfFriendsPanelMediator;
   import game.mvc.AppFacade;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class BagEquipmentListPageBoard extends UISprite
   {
      
      private var _eachLineNumber:uint = 3;
      
      private var _lineMaxNumber:uint = 5;
      
      public var box:UIBox;
      
      private var pageDataList:Array;
      
      public var pageBox:Vector.<Slot>;
      
      public var dropEquipCallBack:Function;
      
      public var doubleClickEquipCallBack:Function;
      
      public var showItemNum:Boolean = false;
      
      public const EACH_LINE_MIN_NUMBER:int = 2;
      
      public const LINE_MAX_NUMBER:int = 5;
      
      public function BagEquipmentListPageBoard()
      {
         var _loc3_:Slot = null;
         super();
         this.pageBox = new Vector.<Slot>();
         this.box = new UIBox();
         this.box.lineMaxChildrenNumber = this._eachLineNumber;
         this.box.lineSpace = 2;
         this.box.styleToLine();
         this.box.x = 7;
         this.box.y = 30;
         this.addChild(this.box);
         var _loc1_:int = this._eachLineNumber * this._lineMaxNumber;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = new Slot();
            this.box.addChild(_loc3_);
            this.pageBox.push(_loc3_);
            _loc3_.addEventListener(HeroesInfoPanelSlotEvent.NAME,this.onBagSlotDrop);
            _loc3_.addEventListener(MouseEvent.DOUBLE_CLICK,this.onDoubleClick);
            _loc2_++;
         }
      }
      
      public function getItemSlot(param1:uint) : Slot
      {
         var _loc2_:int = int(this.pageBox.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(Boolean(this.pageBox[_loc3_].visible && this.pageBox[_loc3_].slotItem) && Boolean(this.pageBox[_loc3_].slotItem is SlotItem) && Boolean((this.pageBox[_loc3_].slotItem as SlotItem).item))
            {
               if((this.pageBox[_loc3_].slotItem as SlotItem).item.item_id == param1)
               {
                  return this.pageBox[_loc3_];
               }
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getItemSlotPosition(param1:uint) : Point
      {
         var _loc2_:int = int(this.pageBox.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(Boolean(this.pageBox[_loc3_].visible && this.pageBox[_loc3_].slotItem) && Boolean(this.pageBox[_loc3_].slotItem is SlotItem) && Boolean((this.pageBox[_loc3_].slotItem as SlotItem).item))
            {
               if((this.pageBox[_loc3_].slotItem as SlotItem).item.item_id == param1)
               {
                  return this.box.localToGlobal(new Point(this.pageBox[_loc3_].x,this.pageBox[_loc3_].y));
               }
            }
            _loc3_++;
         }
         return new Point();
      }
      
      public function refreshData(param1:Array, param2:int = 3, param3:uint = 5) : void
      {
         var _loc7_:SlotItem = null;
         if(param2 > this.EACH_LINE_MIN_NUMBER)
         {
            this._eachLineNumber = param2;
         }
         if(param3 > this.LINE_MAX_NUMBER)
         {
            this._lineMaxNumber = param3;
         }
         this.pageDataList = param1;
         var _loc4_:int = this._eachLineNumber * this._lineMaxNumber;
         var _loc5_:int = int(param1.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            if(_loc6_ < _loc5_)
            {
               _loc7_ = new SlotItem();
               _loc7_.item = param1[_loc6_];
               if(this.showItemNum && param1[_loc6_] != null)
               {
                  _loc7_.num = (param1[_loc6_] as game.items.framework.items.Item).item_num;
               }
               this.pageBox[_loc6_].setItem(_loc7_);
               this.pageBox[_loc6_].visible = true;
               if(_loc7_)
               {
                  this.pageBox[_loc6_].addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
                  this.pageBox[_loc6_].addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
               }
            }
            else
            {
               this.pageBox[_loc6_].removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
               this.pageBox[_loc6_].removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
               this.pageBox[_loc6_].clearInfo();
               this.pageBox[_loc6_].visible = false;
            }
            _loc6_++;
         }
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:Array = null;
         var _loc8_:IBasicInterface = null;
         var _loc9_:IBasicInterface = null;
         var _loc10_:Number = NaN;
         var _loc11_:Array = null;
         var _loc12_:Point = null;
         var _loc2_:Slot = param1.currentTarget as Slot;
         var _loc3_:game.items.framework.items.Item = (_loc2_.slotItem as SlotItem).item;
         var _loc4_:HeroPropertyOfFriendsPanelMediator = AppFacade.instance.retrieveMediator(HeroPropertyOfFriendsPanelMediator.NAME) as HeroPropertyOfFriendsPanelMediator;
         if(_loc3_ == null || _loc4_ == null)
         {
            return;
         }
         var _loc5_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(_loc4_.currentHeroid);
         if(_loc5_ == null)
         {
            return;
         }
         if(_loc3_.template is IEquipmentInterface)
         {
            _loc6_ = _loc5_.getEquipmentAt((_loc3_.template as IEquipmentInterface).type) as game.items.framework.items.Item;
         }
         else if(_loc3_.template is ITreasureInterface)
         {
            _loc6_ = _loc5_.getTreasureAt((_loc3_.template as ITreasureInterface).type) as game.items.framework.items.Item;
         }
         else if(_loc3_.template is IElementInterface)
         {
            _loc6_ = _loc5_.getElementAt((_loc3_.template as IElementInterface).type) as game.items.framework.items.Item;
         }
         if(_loc6_ != null && _loc3_ != null)
         {
            _loc7_ = [];
            _loc8_ = _loc6_.template;
            _loc9_ = _loc3_.template;
            if(_loc8_ is Template_Treasure && Template_Treasure(_loc8_).suit_id > 0)
            {
               _loc11_ = TreasureSuitProperty.getTreasureSuitArr(Template_Treasure(_loc8_).suit_id,_loc4_.currentHeroid);
               _loc7_.push({
                  "txt":Globalization.getString("hero.9"),
                  "temp":_loc8_,
                  "item":_loc6_
               });
               _loc7_.push({
                  "txt":"",
                  "temp":_loc8_,
                  "item":_loc6_,
                  "append":true,
                  "hasArr":_loc11_
               });
               _loc10_ = 320;
            }
            else if(_loc8_ is Template_Equipment && Template_Equipment(_loc8_).suit_id > 0)
            {
               _loc11_ = HeroEquipmens.getEquipSuitArr(Template_Equipment(_loc8_).suit_id,_loc4_.currentHeroid);
               _loc7_.push({
                  "txt":Globalization.getString("hero.9"),
                  "temp":_loc8_,
                  "item":_loc6_
               });
               _loc7_.push({
                  "txt":"",
                  "temp":_loc8_,
                  "item":_loc6_,
                  "append":true,
                  "hasArr":_loc11_
               });
               _loc10_ = 320;
            }
            else
            {
               _loc7_.push({
                  "txt":Globalization.getString("hero.9"),
                  "temp":_loc8_,
                  "item":_loc6_
               });
               _loc10_ = 180;
            }
            if(_loc9_ is Template_Treasure && Template_Treasure(_loc9_).suit_id > 0)
            {
               _loc7_.push({
                  "txt":"",
                  "temp":_loc9_,
                  "item":_loc3_
               });
               _loc7_.push({
                  "txt":"",
                  "temp":_loc9_,
                  "item":_loc3_,
                  "append":true
               });
               _loc10_ += 320;
            }
            else if(_loc9_ is Template_Equipment && Template_Equipment(_loc9_).suit_id > 0)
            {
               _loc7_.push({
                  "txt":"",
                  "temp":_loc9_,
                  "item":_loc3_
               });
               _loc7_.push({
                  "txt":"",
                  "temp":_loc9_,
                  "item":_loc3_,
                  "append":true
               });
               _loc10_ += 320;
            }
            else
            {
               _loc7_.push({
                  "txt":"",
                  "temp":_loc9_,
                  "item":_loc3_
               });
               _loc10_ += 180;
            }
            IconInfoMC.setContrastObjectContent(_loc7_);
            _loc12_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
            _loc12_ = _loc2_.parent.localToGlobal(_loc12_);
            _loc12_.x -= _loc10_;
            IconInfoMC.showInfoMcs(_loc12_,_loc2_.width);
         }
      }
      
      protected function onDoubleClick(param1:MouseEvent) : void
      {
         var _loc2_:Slot = param1.target as Slot;
         if(Boolean(_loc2_.slotItem) && Boolean((_loc2_.slotItem as SlotItem).item) && (_loc2_.slotItem as SlotItem).item.item_id > 0)
         {
            this.doubleClickEquipCallBack((_loc2_.slotItem as SlotItem).item);
         }
      }
      
      protected function onBagSlotDrop(param1:HeroesInfoPanelSlotEvent) : void
      {
         this.dropEquipCallBack(param1.item);
      }
      
      public function get eachLineNumber() : uint
      {
         return this._eachLineNumber;
      }
   }
}

