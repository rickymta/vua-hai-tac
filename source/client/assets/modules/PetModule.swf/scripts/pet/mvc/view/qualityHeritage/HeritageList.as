package pet.mvc.view.qualityHeritage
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
   import pet.mvc.mc.PetSlot;
   import util.Globalization;
   
   public class HeritageList extends UISprite
   {
      
      public static const SELECTED:String = "pet_selected";
      
      private var box:UIBox;
      
      private var btn_page:PageNavigator;
      
      private var ROW:int = 2;
      
      private var LINE:int = 5;
      
      private var _data:Array;
      
      private var _selectedPet:String = "";
      
      private var _isHeritage:Boolean;
      
      private var title:Label;
      
      public function HeritageList()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(125,380);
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
         this.btn_page.y = 344;
         addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshPageData();
      }
      
      public function setData(param1:Array, param2:Boolean) : void
      {
         this._data = param1.sortOn(["grow_up_lv","quality","lv"],[Array.DESCENDING,Array.DESCENDING,Array.DESCENDING]);
         this._isHeritage = param2;
         if(param2)
         {
            this.title.text = Globalization.getString("petSys.76");
         }
         else
         {
            this.title.text = Globalization.getString("petSys.77");
         }
         var _loc3_:int = Math.ceil(param1.length / (this.ROW * this.LINE));
         this.btn_page.init(1,_loc3_);
         this.freshPageData();
      }
      
      private function freshPageData() : void
      {
         var _loc4_:PetSlot = null;
         var _loc1_:int = int(this.btn_page.currentPage);
         var _loc2_:int = (_loc1_ - 1) * (this.ROW * this.LINE);
         var _loc3_:int = _loc1_ * (this.ROW * this.LINE);
         clearAllChild(this.box);
         while(_loc2_ < _loc3_)
         {
            if(this._data[_loc2_])
            {
               _loc4_ = new PetSlot();
               if(PetData(this._data[_loc2_]).id == this._selectedPet)
               {
                  _loc4_.selected = true;
               }
               _loc4_.setData(this._data[_loc2_],this._isHeritage);
               _loc4_.addEventListener(MouseEvent.CLICK,this.selectedPetHandler);
               this.box.addChild(_loc4_);
            }
            _loc2_++;
         }
      }
      
      private function selectedPetHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = this._selectedPet;
         var _loc3_:PetSlot = this.box.getChildByName(this._selectedPet) as PetSlot;
         _loc3_ && (_loc3_.selected = false);
         this._selectedPet = PetSlot(param1.currentTarget).name;
         PetSlot(param1.currentTarget).selected = true;
         dispatchEvent(new DataEvent(SELECTED,false,false,_loc2_));
      }
      
      public function get selectedPet() : String
      {
         return this._selectedPet;
      }
      
      public function set selectedPet(param1:String) : void
      {
         var _loc2_:PetSlot = this.box.getChildByName(this._selectedPet) as PetSlot;
         _loc2_ && (_loc2_.selected = false);
         this._selectedPet = param1;
         var _loc3_:PetSlot = PetSlot(this.box.getChildByName(this._selectedPet));
         _loc3_ && (_loc3_.selected = true);
      }
   }
}

