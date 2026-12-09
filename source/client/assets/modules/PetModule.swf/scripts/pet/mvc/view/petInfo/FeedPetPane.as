package pet.mvc.view.petInfo
{
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.events.PageNavigatorEvent;
   import game.events.SlotEvent;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.SlotTemplete;
   import pet.mvc.mc.FeedFishSlot;
   import util.Globalization;
   
   public class FeedPetPane extends Sprite
   {
      
      public static const FEED_PET:String = "feedPet";
      
      private var btn_page:BigPageNavigator;
      
      private var box:UIBox;
      
      private var _itemsList:Array;
      
      private const PAGENUM:int = 8;
      
      public var btn_feedAll:Button;
      
      public function FeedPetPane()
      {
         super();
         this.btn_feedAll = new Button(Globalization.getString("petSys.30"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this.btn_feedAll.x = 240;
         this.btn_feedAll.y = 0;
         this.btn_feedAll.enabled = false;
         addChild(this.btn_feedAll);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_15");
         _loc1_.setSize(550,68);
         _loc1_.y = 33;
         addChild(_loc1_);
         this.box = new UIBox();
         this.box.x = 20;
         this.box.rowSpace = 14;
         this.box.lineMaxChildrenNumber = 20;
         this.btn_page = new BigPageNavigator(550,58,UIManager.getMultiUISkin("btn_left_soultansfer"),UIManager.getMultiUISkin("btn_right_soultansfer"));
         this.btn_page.addToContainer(this.box);
         this.btn_page.y = 37;
         addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this.addEventListener(MouseEvent.CLICK,this.clickThisHandler);
      }
      
      private function clickThisHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         param1.stopImmediatePropagation();
         this.box.x = (param1.currentPage - 1) * 55;
      }
      
      public function setData(param1:Array) : void
      {
         var _loc5_:FeedFishSlot = null;
         var _loc6_:String = null;
         var _loc7_:SlotTemplete = null;
         this.box.clearAllChild(this.box);
         IconInfoMC.hide();
         this._itemsList = param1;
         var _loc2_:int = int(this._itemsList.length);
         var _loc3_:int = 1;
         if(_loc2_ > 8)
         {
            _loc3_ = _loc2_ - this.PAGENUM + 1;
         }
         this.btn_page.init(1,_loc3_);
         this.btn_feedAll.enabled = _loc2_;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = new FeedFishSlot();
            _loc6_ = ItemManager.getInstance().getItemTemplate(param1[_loc4_].itemTemplateID).itemSmall;
            _loc7_ = new SlotTemplete();
            _loc7_.tempID = param1[_loc4_].itemTemplateID;
            _loc7_.num = param1[_loc4_].item_num;
            _loc5_.setItem(_loc7_,false,false,false);
            _loc5_.name = _loc7_.tempID.toString();
            _loc5_.addEventListener(SlotEvent.DOCLICK,this.clickHandler);
            this.box.addChild(_loc5_);
            _loc4_++;
         }
      }
      
      public function updateFeedNumByTempID(param1:int) : Point
      {
         var _loc2_:FeedFishSlot = this.box.getChildByName(param1.toString()) as FeedFishSlot;
         var _loc3_:Point = this.box.localToGlobal(new Point(_loc2_.x + _loc2_.width,_loc2_.y));
         --SlotTemplete(_loc2_.slotItem).num;
         if(SlotTemplete(_loc2_.slotItem).num <= 0)
         {
            this.box.removeChild(_loc2_);
         }
         else
         {
            _loc2_.setItem(SlotTemplete(_loc2_.slotItem),false,false,false);
         }
         if(this.box.numChildren <= 0)
         {
            this.btn_feedAll.enabled = false;
         }
         return _loc3_;
      }
      
      private function clickHandler(param1:Event) : void
      {
         dispatchEvent(new DataEvent(FEED_PET,false,false,SlotTemplete(FeedFishSlot(param1.currentTarget).slotItem).tempID.toString()));
      }
   }
}

