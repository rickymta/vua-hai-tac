package spirit.mvc.view.heritage
{
   import flash.events.MouseEvent;
   import game.data.spirit.SpiritData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import spirit.mvc.event.SpiritEvent;
   import spirit.mvc.mc.SpiritSlot;
   
   public class HeritageList extends UISprite
   {
      
      private const ROW:int = 5;
      
      private const LINE:int = 2;
      
      public var title:Label;
      
      public var spiritList:UIBox;
      
      public var pageBtn:PageNavigator;
      
      private var mcList:Vector.<SpiritSlot>;
      
      private var _dataList:Array;
      
      private var _selectedPos:int;
      
      private var _selectSpiritUid:String = "";
      
      public function HeritageList()
      {
         var _loc3_:SpiritSlot = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(125,381);
         addChild(_loc1_);
         this.title = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = "center";
         this.title.x = 5;
         this.title.y = 3;
         this.title.width = 114;
         addChild(this.title);
         this.spiritList = new UIBox();
         this.spiritList.x = 10;
         this.spiritList.y = 28;
         this.spiritList.rowMaxChildrenNumber = this.ROW;
         this.spiritList.lineMaxChildrenNumber = this.LINE;
         this.spiritList.lineSpace = 8;
         this.spiritList.rowSpace = 6;
         addChild(this.spiritList);
         this.mcList = new Vector.<SpiritSlot>();
         var _loc2_:uint = 0;
         while(_loc2_ < this.NUM_PER_PAGE)
         {
            _loc3_ = new SpiritSlot();
            _loc3_.visible = false;
            this.spiritList.addChild(_loc3_);
            this.mcList.push(_loc3_);
            _loc3_.addEventListener(MouseEvent.CLICK,this.click_Handler);
            _loc2_++;
         }
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 12;
         this.pageBtn.y = 344;
         addChild(this.pageBtn);
         this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function click_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.mcList.indexOf(param1.currentTarget);
         var _loc3_:int = (this.pageBtn.currentPage - 1) * this.NUM_PER_PAGE + _loc2_;
         if(_loc3_ < 0 || !this._dataList[_loc3_])
         {
            return;
         }
         this.mcList[this._selectedPos % this.NUM_PER_PAGE].setSelect(false);
         this._selectedPos = _loc3_;
         this._selectSpiritUid = this._dataList[this._selectedPos].uid;
         this.mcList[_loc2_].setSelect(true);
         dispatchEvent(new SpiritEvent(SpiritEvent.SPIRIT_HERITAGE_LIST_SELECT,this._selectSpiritUid));
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshPageData();
      }
      
      public function setData(param1:Array, param2:String = "", param3:Boolean = true) : void
      {
         this._dataList = param1;
         this.title.text = param2;
         var _loc4_:int = param3 ? 1 : int(this.pageBtn.currentPage);
         var _loc5_:int = Math.ceil(this._dataList.length / this.NUM_PER_PAGE);
         this.pageBtn.init(_loc4_,_loc5_);
         this.freshPageData();
      }
      
      private function freshPageData() : void
      {
         var _loc3_:uint = 0;
         var _loc4_:SpiritData = null;
         var _loc5_:SpiritSlot = null;
         var _loc1_:int = int(this.pageBtn.currentPage);
         var _loc2_:uint = 0;
         while(_loc2_ < this.NUM_PER_PAGE)
         {
            _loc3_ = (_loc1_ - 1) * this.NUM_PER_PAGE + _loc2_;
            _loc4_ = this._dataList[_loc3_];
            _loc5_ = this.mcList[_loc2_];
            _loc5_.clearInfo();
            _loc5_.visible = false;
            if(_loc4_)
            {
               _loc5_.visible = true;
               _loc5_.setData(_loc4_);
            }
            _loc2_++;
         }
      }
      
      private function selectedPetHandler(param1:MouseEvent) : void
      {
      }
      
      public function set selectedPet(param1:String) : void
      {
      }
      
      public function get NUM_PER_PAGE() : int
      {
         return this.ROW * this.LINE;
      }
   }
}

