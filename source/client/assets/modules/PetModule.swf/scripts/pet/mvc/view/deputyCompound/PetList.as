package pet.mvc.view.deputyCompound
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.pet.PetData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import pet.mvc.mc.DeputPetSlot;
   import util.Globalization;
   
   public class PetList extends UISprite
   {
      
      public static const SELECTED:String = "pet_selecte";
      
      public var box:UIBox;
      
      public var title:Label;
      
      public var btn_page:PageNavigator;
      
      public var arrSlot:Array = [];
      
      private var ROW:int = 2;
      
      private var LINE:int = 5;
      
      private var _data:Array;
      
      private var _selectedPet:String = "";
      
      private var _isHeritage:Boolean;
      
      public function PetList()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(125,363);
         addChild(_loc1_);
         this.title = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = "center";
         this.title.x = 5;
         this.title.y = 3;
         this.title.width = 114;
         addChild(this.title);
         this.box = new UIBox();
         this.box.x = 10;
         this.box.y = 28;
         this.box.rowMaxChildrenNumber = this.LINE;
         this.box.lineMaxChildrenNumber = this.ROW;
         this.box.lineSpace = 8;
         this.box.rowSpace = 6;
         addChild(this.box);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 12;
         this.btn_page.y = 335;
         addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      public function setData(param1:Array, param2:Boolean) : void
      {
         this._data = param1.sortOn(["quality"],[Array.DESCENDING]);
         this._isHeritage = param2;
         this.title.text = Globalization.getString("petSys.76");
         var _loc3_:int = Math.ceil(param1.length / (this.ROW * this.LINE));
         this.btn_page.init(1,_loc3_);
         this.freshPageData();
      }
      
      private function freshPageData() : void
      {
         var _loc4_:DeputPetSlot = null;
         this.arrSlot = [];
         var _loc1_:int = int(this.btn_page.currentPage);
         var _loc2_:int = (_loc1_ - 1) * (this.ROW * this.LINE);
         var _loc3_:int = _loc1_ * (this.ROW * this.LINE);
         clearAllChild(this.box);
         while(_loc2_ < _loc3_)
         {
            if(this._data[_loc2_])
            {
               _loc4_ = new DeputPetSlot();
               if(PetData(this._data[_loc2_]).id == this._selectedPet)
               {
                  _loc4_.selected = true;
               }
               _loc4_.setData(this._data[_loc2_],this._isHeritage);
               _loc4_.addEventListener(MouseEvent.CLICK,this.selectedPetHandler);
               this.arrSlot.push(_loc4_);
               this.box.addChild(_loc4_);
            }
            _loc2_++;
         }
      }
      
      public function selectPet(param1:PetData) : void
      {
         var _loc2_:int = int(this.arrSlot.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._data[_loc3_])
            {
               if(PetData(this.arrSlot[_loc3_]._petDt).id == param1.id)
               {
                  DeputPetSlot(this.arrSlot[_loc3_]).selected = true;
               }
               else
               {
                  DeputPetSlot(this.arrSlot[_loc3_]).selected = false;
               }
            }
            _loc3_++;
         }
      }
      
      public function updatePet(param1:PetData) : void
      {
         var _loc2_:int = int(this.arrSlot.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._data[_loc3_])
            {
               if(PetData(this.arrSlot[_loc3_]._petDt).id == param1.id)
               {
                  DeputPetSlot(this.arrSlot[_loc3_]).enable = false;
               }
               else
               {
                  DeputPetSlot(this.arrSlot[_loc3_]).enable = true;
               }
            }
            _loc3_++;
         }
      }
      
      private function selectedPetHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = this._selectedPet;
         var _loc3_:DeputPetSlot = this.box.getChildByName(this._selectedPet) as DeputPetSlot;
         _loc3_ && (_loc3_.selected = false);
         this._selectedPet = DeputPetSlot(param1.currentTarget).name;
         DeputPetSlot(param1.currentTarget).selected = true;
         dispatchEvent(new DataEvent(SELECTED,false,false,_loc2_));
      }
      
      public function get selectedPet() : String
      {
         return this._selectedPet;
      }
      
      public function set selectedPet(param1:String) : void
      {
         var _loc2_:DeputPetSlot = this.box.getChildByName(this._selectedPet) as DeputPetSlot;
         _loc2_ && (_loc2_.selected = false);
         this._selectedPet = param1;
         var _loc3_:DeputPetSlot = DeputPetSlot(this.box.getChildByName(this._selectedPet));
         _loc3_ && (_loc3_.selected = true);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshPageData();
      }
   }
}

