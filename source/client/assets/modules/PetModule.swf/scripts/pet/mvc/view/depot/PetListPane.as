package pet.mvc.view.depot
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.pet.PetData;
   import game.events.PageNavigatorEvent;
   import game.manager.UrlManager;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import pet.mvc.mc.PetListMC;
   import util.Globalization;
   
   public class PetListPane extends UISprite
   {
      
      public static const OPEN_DEPOT_SLOT:String = "openPetSlot";
      
      public static const SELECTED_PET:String = "selected_Pet";
      
      public static const SELL_PET:String = "sell_Pet";
      
      private const PAGE_PER_NUM:uint = 6;
      
      private var space:uint = 2;
      
      private var _listMC:PetListMC;
      
      private var infoMCLists:Array;
      
      private var petsDataList:Array;
      
      private var currentPage:uint;
      
      private var _selectedPet:String;
      
      private var canUseSlot:int;
      
      private var selectedPos:int;
      
      private var maxSlot:int;
      
      public function PetListPane()
      {
         super();
         this._listMC = new PetListMC();
         addChild(this._listMC);
         this.infoMCLists = [];
         this.petsDataList = [];
         this._listMC.title.text = Globalization.getString("pet.22");
         this._listMC.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this.initPetList();
      }
      
      private function initPetList() : void
      {
         var _loc2_:PetInfoSlot = null;
         this._listMC.petList.lineMaxChildrenNumber = 1;
         this._listMC.petList.rowMaxChildrenNumber = this.PAGE_PER_NUM;
         this._listMC.petList.lineSpace = this.space;
         var _loc1_:uint = 0;
         while(_loc1_ < this.PAGE_PER_NUM)
         {
            _loc2_ = new PetInfoSlot();
            _loc2_.visible = false;
            this._listMC.petList.addChild(_loc2_);
            this.infoMCLists.push(_loc2_);
            _loc2_.btn_openPos.addEventListener(MouseEvent.CLICK,this.openPetPosition_Handler);
            _loc2_.addEventListener(MouseEvent.CLICK,this.click_Handler);
            _loc1_++;
         }
      }
      
      private function clickSellPet_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(SELL_PET));
      }
      
      private function click_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.infoMCLists.indexOf(param1.currentTarget);
         var _loc3_:int = (this.currentPage - 1) * this.PAGE_PER_NUM + _loc2_;
         if(!this.petsDataList[_loc3_])
         {
            return;
         }
         this.infoMCLists[this.selectedPos % this.PAGE_PER_NUM].filters = [];
         this.selectedPos = _loc3_;
         this.infoMCLists[_loc2_].filters = [FilterLib.glow_inner_0xFF9900];
         this._selectedPet = PetData(this.petsDataList[this.selectedPos]).id;
         dispatchEvent(new DataEvent(SELECTED_PET,false,false,this.selectedPet));
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.currentPage = param1.currentPage;
         this.refreshPageData(this.petsDataList);
      }
      
      private function refreshPageData(param1:Array) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:PetData = null;
         var _loc6_:PetInfoSlot = null;
         var _loc2_:int = 0;
         var _loc3_:uint = 0;
         while(_loc3_ < this.PAGE_PER_NUM)
         {
            _loc4_ = (this.currentPage - 1) * this.PAGE_PER_NUM + _loc3_;
            _loc5_ = param1[_loc4_];
            _loc6_ = this.infoMCLists[_loc3_];
            _loc6_.clearInfo();
            _loc6_.btn_openPos.visible = false;
            _loc6_.visible = false;
            if(_loc5_)
            {
               _loc6_.visible = true;
               this.setInfoSlotData(this.infoMCLists[_loc3_],_loc5_);
            }
            else if(_loc4_ <= this.canUseSlot - 1)
            {
               _loc6_.visible = true;
            }
            else if(this.maxSlot != this.canUseSlot)
            {
               if(_loc2_ == 0)
               {
                  _loc6_.visible = true;
                  _loc6_.buttonMode = false;
                  _loc6_.btn_openPos.visible = true;
                  _loc2_++;
               }
            }
            _loc3_++;
         }
      }
      
      private function setInfoSlotData(param1:PetInfoSlot, param2:PetData) : void
      {
         if(!param1)
         {
            return;
         }
         if(param2.id == this.selectedPet)
         {
            param1.filters = [FilterLib.glow_inner_0xFF9900];
         }
         else
         {
            param1.filters = [];
         }
         param1.name = param2.id;
         param1.txt_lv.text = "Lv." + param2.lv;
         param1.txt_name.text = param2.name;
         param1.head.setData(UrlManager.getPetIconUrl(param2.icon));
      }
      
      public function setData(param1:Array, param2:int) : void
      {
         this.petsDataList = param1;
         this.currentPage = 1;
         this.canUseSlot = param2;
         this.maxSlot = VIPManager.instance.getMaxVIPData().depotSlotOpenNum;
         this._listMC.txt_petNum.text = param1.length + "/" + param2;
         if(this.maxSlot == param2)
         {
            this._listMC.pageBtn.init(this.currentPage,Math.ceil(param2 / this.PAGE_PER_NUM));
         }
         else
         {
            this._listMC.pageBtn.init(this.currentPage,Math.ceil((param2 + 1) / this.PAGE_PER_NUM));
         }
         this.refreshPageData(this.petsDataList);
         if(param1.length)
         {
            PetInfoSlot(this.infoMCLists[0]).dispatchEvent(new MouseEvent(MouseEvent.MOUSE_DOWN));
         }
         this.infoMCLists[0].dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      public function freshCurrentPage(param1:int, param2:int, param3:Array = null) : void
      {
         param3 && (this.petsDataList = param3);
         this.canUseSlot = param1;
         this._listMC.txt_petNum.text = param2 + "/" + param1;
         if(this.maxSlot == param1)
         {
            this._listMC.pageBtn.init(this.currentPage,Math.ceil(param1 / this.PAGE_PER_NUM));
         }
         else
         {
            this._listMC.pageBtn.init(this.currentPage,Math.ceil((param1 + 1) / this.PAGE_PER_NUM));
         }
         this.refreshPageData(this.petsDataList);
      }
      
      public function freshPet(param1:int) : void
      {
         var _loc2_:int = (this.currentPage - 1) * this.PAGE_PER_NUM;
         var _loc3_:int = this.currentPage * this.PAGE_PER_NUM;
         var _loc4_:int = _loc2_;
         while(_loc4_ < _loc3_)
         {
            if(this.petsDataList[_loc4_])
            {
               if(int(PetData(this.petsDataList[_loc4_]).id) == param1)
               {
                  this.setInfoSlotData(this.infoMCLists[_loc4_],PetData(this.petsDataList[_loc4_]));
                  break;
               }
            }
            _loc4_++;
         }
      }
      
      private function openPetPosition_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(OPEN_DEPOT_SLOT));
      }
      
      public function set selectedPet(param1:String) : void
      {
         this._selectedPet = param1;
         this.infoMCLists[this.selectedPos % this.PAGE_PER_NUM].filters = [];
      }
      
      public function get selectedPet() : String
      {
         return this._selectedPet;
      }
   }
}

import flash.display.Sprite;
import flash.events.MouseEvent;
import game.manager.UIManager;
import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.container.Icon;
import mmo.ui.control.UISkin;
import mmo.ui.control.button.Button;
import mmo.ui.control.label.Label;
import util.Globalization;

class PetInfoSlot extends Sprite
{
   
   public var head:Icon;
   
   public var txt_lv:Label;
   
   public var txt_name:Label;
   
   public var bg:UISkin;
   
   public var btn_openPos:Button;
   
   private var overbg:UISkin;
   
   private var selectbg:UISkin;
   
   public function PetInfoSlot()
   {
      super();
      this.bg = UIManager.getUISkin("descBorder");
      this.bg.setSize(142,60);
      addChild(this.bg);
      this.overbg = UIManager.getUISkin("focus_general");
      this.overbg.setSize(142,60);
      this.overbg.visible = false;
      addChild(this.overbg);
      this.bg = UIManager.getUISkin("formation_bg");
      this.bg.x = 6;
      this.bg.y = 6;
      addChild(this.bg);
      this.head = new Icon();
      this.head.x = 6;
      this.head.y = 6;
      addChild(this.head);
      this.txt_lv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
      this.txt_lv.y = 17;
      this.txt_lv.x = 57;
      addChild(this.txt_lv);
      this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
      this.txt_name.y = 32;
      this.txt_name.x = 57;
      addChild(this.txt_name);
      this.btn_openPos = new Button(Globalization.getString("pet.2"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
      this.btn_openPos.setTextOffset(0,-2);
      this.btn_openPos.x = 60;
      this.btn_openPos.y = 30;
      addChild(this.btn_openPos);
      this.selectbg = UIManager.getUISkin("selected_general");
      this.selectbg.setSize(150,68);
      this.selectbg.x = -4;
      this.selectbg.y = -4;
      addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
      addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
   }
   
   private function rollOutHandler(param1:MouseEvent) : void
   {
      this.overbg.visible = false;
   }
   
   private function rollOverHandler(param1:MouseEvent) : void
   {
      this.overbg.visible = true;
   }
   
   public function clearInfo() : void
   {
      this.head.clear();
      this.txt_name.text = "";
      this.txt_lv.text = "";
      this.selectbg.parent && removeChild(this.selectbg);
      this.name = "";
   }
   
   override public function set filters(param1:Array) : void
   {
      if(param1.length)
      {
         addChild(this.selectbg);
      }
      else
      {
         this.selectbg.parent && removeChild(this.selectbg);
      }
   }
}
