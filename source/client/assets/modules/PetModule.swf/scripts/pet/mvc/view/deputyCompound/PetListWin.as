package pet.mvc.view.deputyCompound
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.items.ItemQualityInfo;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class PetListWin extends UISprite
   {
      
      public static const OPEN_DEPOT_SLOT:String = "openPetSlot";
      
      public static const SELL_PET:String = "sell_Pet";
      
      private var _listMC:PetMc;
      
      private var infoMCLists:Array;
      
      private var petsDataList:Array;
      
      private const PAGE_PER_NUM:uint = 4;
      
      private var space:uint = 2;
      
      private var currentPage:uint;
      
      private var _selectedPet:String;
      
      private var canUseSlot:int;
      
      private var selectedPos:int;
      
      private var maxSlot:int;
      
      public function PetListWin()
      {
         super();
         this._listMC = new PetMc();
         addChild(this._listMC);
         this.infoMCLists = [];
         this.petsDataList = [];
         this._listMC.title.text = Globalization.getString("pet.22");
         this._listMC.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this._listMC.btn_openPos.addEventListener(MouseEvent.CLICK,this.openPetPosition_Handler);
         this._listMC.btn_salePet.addEventListener(MouseEvent.CLICK,this.sellPet_Handler);
         this.initPetList();
      }
      
      private function sellPet_Handler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            dispatchEvent(new Event(SELL_PET));
         }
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
            _loc2_.addEventListener(MouseEvent.CLICK,this.click_Handler);
            _loc1_++;
         }
      }
      
      public function refreshData() : void
      {
         this.refreshPageData(this.petsDataList);
      }
      
      public function setEquip(param1:int) : void
      {
         this.refreshPageData(this.petsDataList,param1);
      }
      
      public function setData(param1:Array, param2:int) : void
      {
         this.petsDataList = this.getInvitePetsData(param1);
         this.currentPage = this._listMC.pageBtn.currentPage;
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
      }
      
      public function getInvitePetsData(param1:Array) : Array
      {
         var filterLevel:Function;
         var i:int = 0;
         var lvData:Array = null;
         var data:Array = param1;
         var petsData:Array = [];
         i = 7;
         while(i > -1)
         {
            filterLevel = function(param1:*, param2:int, param3:Array):Boolean
            {
               return PetData(param1).quality == i && PetData(param1).lv > 0;
            };
            lvData = data.filter(filterLevel).sortOn("lv",Array.DESCENDING | Array.NUMERIC);
            petsData = petsData.concat(lvData);
            i--;
         }
         return petsData;
      }
      
      public function setOrder(param1:PetData, param2:PetData) : Number
      {
         var _loc3_:int = int(param1.quality);
         var _loc4_:int = int(param2.quality);
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(_loc3_ == _loc4_)
         {
            return 0;
         }
         return -1;
      }
      
      private function refreshPageData(param1:Array, param2:int = 0) : void
      {
         var _loc7_:PetData = null;
         var _loc8_:uint = 0;
         var _loc9_:PetData = null;
         var _loc10_:PetInfoSlot = null;
         var _loc3_:int = 0;
         var _loc4_:uint = (this.currentPage - 1) * this.PAGE_PER_NUM;
         var _loc5_:PetData = param1[_loc4_];
         if(this.selectedPet)
         {
            _loc7_ = MainData.getInstance().petDeputyData.getPetDataByPetID(String(this.selectedPet));
            dispatchEvent(new BaseEvent("petInfo_detail",_loc7_));
         }
         else
         {
            dispatchEvent(new BaseEvent("petInfo_detail",_loc5_));
         }
         var _loc6_:uint = 0;
         while(_loc6_ < this.PAGE_PER_NUM)
         {
            _loc8_ = (this.currentPage - 1) * this.PAGE_PER_NUM + _loc6_;
            _loc9_ = param1[_loc8_];
            _loc10_ = this.infoMCLists[_loc6_];
            _loc10_.clearInfo();
            _loc10_.visible = false;
            if(_loc9_)
            {
               _loc10_.visible = true;
               this.setInfoSlotData(this.infoMCLists[_loc6_],_loc9_);
            }
            else if(_loc8_ <= this.canUseSlot - 1)
            {
               _loc10_.visible = true;
            }
            else if(this.maxSlot == this.canUseSlot)
            {
            }
            _loc6_++;
         }
      }
      
      private function setInfoSlotData(param1:PetInfoSlot, param2:PetData) : void
      {
         var xml:XML;
         var color:uint = 0;
         var obj:PetInfoSlot = param1;
         var pt:PetData = param2;
         if(!obj)
         {
            return;
         }
         if(pt.id == this.selectedPet)
         {
            obj.filters = [FilterLib.glow_inner_0xFF9900];
         }
         else
         {
            obj.filters = [];
         }
         if(MainData.getInstance().petDeputyData.cur_pet != 0)
         {
            if(int(pt.id) == MainData.getInstance().petDeputyData.cur_pet)
            {
               obj.equip.visible = true;
            }
            else
            {
               obj.equip.visible = false;
            }
         }
         else
         {
            obj.equip.visible = false;
         }
         obj.name = pt.id;
         xml = XmlManager.getXml("pet").elements().(@id == pt.tid)[0];
         if(pt.lv < xml.@levelmax)
         {
            obj.txt_lv.text = "Lv." + pt.lv;
         }
         else
         {
            obj.txt_lv.text = "Lv." + String(xml.@levelmax);
         }
         obj.type_text.text = pt.type;
         obj.txt_name.text = pt.name;
         color = uint(ItemQualityInfo.getQualityColor(pt.quality));
         obj.txt_name.textColor = obj.type_text.textColor = color;
         obj.head.setData(UrlManager.getPetIconUrl(pt.icon));
         if(pt.lock == 0)
         {
            obj.lock.visible = false;
         }
         else
         {
            obj.lock.visible = true;
         }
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
      
      private function openPetPosition_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(OPEN_DEPOT_SLOT));
      }
      
      private function click_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.infoMCLists.indexOf(param1.currentTarget);
         this.infoMCLists[this.selectedPos % this.PAGE_PER_NUM].filters = [];
         this.infoMCLists[0].filters = [];
         var _loc3_:int = (this.currentPage - 1) * this.PAGE_PER_NUM + _loc2_;
         if(!this.petsDataList[_loc3_])
         {
            return;
         }
         this.selectedPos = _loc3_;
         this.infoMCLists[_loc2_].filters = [FilterLib.glow_inner_0xFF9900];
         this._selectedPet = PetData(this.petsDataList[this.selectedPos]).id;
         dispatchEvent(new BaseEvent("petInfo_detail",this.petsDataList[this.selectedPos]));
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.currentPage = param1.currentPage;
         this.refreshPageData(this.petsDataList);
      }
   }
}

import flash.events.MouseEvent;
import game.manager.UIManager;
import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.container.Icon;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;

class PetInfoSlot extends UISprite
{
   
   public var head:Icon;
   
   public var txt_lv:Label;
   
   public var txt_name:Label;
   
   public var bg:UISkin;
   
   private var overbg:UISkin;
   
   private var selectbg:UISkin;
   
   public var lock:UISkin;
   
   public var equip:UISkin;
   
   public var type_text:Label;
   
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
      this.equip = UIManager.getUISkin("equipmentPet");
      this.equip.x = 108;
      this.equip.y = 2;
      this.equip.visible = false;
      addChild(this.equip);
      this.lock = UIManager.getUISkin("small_lock");
      this.lock.x = 111;
      this.lock.y = 35;
      this.lock.visible = false;
      addChild(this.lock);
      this.txt_lv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
      this.txt_lv.y = 2;
      this.txt_lv.x = 57;
      addChild(this.txt_lv);
      this.type_text = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
      this.type_text.x = 57;
      this.type_text.y = 17;
      addChild(this.type_text);
      this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
      this.txt_name.y = 32;
      this.txt_name.x = 57;
      addChild(this.txt_name);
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
      this.type_text.text = "";
      this.equip.visible = false;
      this.selectbg.parent && removeChild(this.selectbg);
      this.lock.visible = false;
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
   
   override public function get height() : Number
   {
      return 62;
   }
   
   override public function get width() : Number
   {
      return 163;
   }
}
