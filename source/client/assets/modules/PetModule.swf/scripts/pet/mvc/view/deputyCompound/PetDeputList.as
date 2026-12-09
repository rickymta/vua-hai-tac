package pet.mvc.view.deputyCompound
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.items.ItemQualityInfo;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class PetDeputList extends UISprite
   {
      
      private var _listMC:PetDeputMc;
      
      private var infoMCLists:Array;
      
      private var petsDataList:Array;
      
      private var currentPage:uint;
      
      private var _selectedPet:String;
      
      private var selectedPos:int;
      
      private const PAGE_PER_NUM:uint = 5;
      
      private var type:int;
      
      public function PetDeputList()
      {
         super();
         this._listMC = new PetDeputMc();
         addChild(this._listMC);
         this.infoMCLists = [];
         this.petsDataList = [];
         this._listMC.title.text = Globalization.getString("deputyPet.68");
         this._listMC.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this.initPetList();
      }
      
      public function setData(param1:Array, param2:int = 0) : void
      {
         var _loc5_:PetData = null;
         var _loc3_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = param1[_loc4_];
            if(_loc5_.pet_quality_upValue != 0)
            {
               _loc3_.push(_loc5_);
            }
            _loc4_++;
         }
         this.petsDataList = _loc3_.sortOn(["quality","lv"],[Array.DESCENDING,Array.DESCENDING]);
         this.currentPage = 1;
         this.type = param2;
         this._listMC.pageBtn.init(this.currentPage,Math.ceil(_loc3_.length / this.PAGE_PER_NUM));
         this.refreshPageData(this.petsDataList);
      }
      
      private function refreshPageData(param1:Array, param2:int = 0) : void
      {
         var _loc7_:uint = 0;
         var _loc8_:PetData = null;
         var _loc9_:PetInfoSlot = null;
         var _loc3_:int = 0;
         var _loc4_:uint = (this.currentPage - 1) * this.PAGE_PER_NUM;
         var _loc5_:PetData = param1[_loc4_];
         var _loc6_:uint = 0;
         while(_loc6_ < this.PAGE_PER_NUM)
         {
            _loc7_ = (this.currentPage - 1) * this.PAGE_PER_NUM + _loc6_;
            _loc8_ = param1[_loc7_];
            _loc9_ = this.infoMCLists[_loc6_];
            _loc9_.clearInfo();
            _loc9_.visible = false;
            if(_loc8_)
            {
               _loc9_.visible = true;
               this.setInfoSlotData(this.infoMCLists[_loc6_],_loc8_);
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
         obj.petData = pt;
         if(pt.id == this.selectedPet)
         {
            obj.filters = [FilterLib.glow_inner_0xFF9900];
         }
         else
         {
            obj.filters = [];
         }
         if(this.type == 1)
         {
            obj.equip.visible = false;
         }
         else if(MainData.getInstance().petDeputyData.cur_pet != 0)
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
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.currentPage = param1.currentPage;
         this.refreshPageData(this.petsDataList);
      }
      
      private function initPetList() : void
      {
         var _loc2_:PetInfoSlot = null;
         this._listMC.petList.lineMaxChildrenNumber = 1;
         this._listMC.petList.rowMaxChildrenNumber = this.PAGE_PER_NUM;
         this._listMC.petList.lineSpace = 2;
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
      
      public function set selectedPet(param1:String) : void
      {
         this._selectedPet = param1;
         this.infoMCLists[this.selectedPos % this.PAGE_PER_NUM].filters = [];
      }
      
      public function get selectedPet() : String
      {
         return this._selectedPet;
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
         dispatchEvent(new BaseEvent("petDeputInfo_detail",this.petsDataList[this.selectedPos]));
      }
   }
}

import flash.display.Sprite;
import flash.events.MouseEvent;
import game.data.pet.PetData;
import game.manager.UIManager;
import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.container.Icon;
import mmo.ui.control.UISkin;
import mmo.ui.control.customTooltip.CustomToolTipManager;
import mmo.ui.control.customTooltip.IToolTipAble;
import mmo.ui.control.label.Label;
import pet.mvc.mc.PetDeputQualityTip;

class PetInfoSlot extends Sprite implements IToolTipAble
{
   
   public var head:Icon;
   
   public var txt_lv:Label;
   
   public var txt_name:Label;
   
   public var bg:UISkin;
   
   private var overbg:UISkin;
   
   private var selectbg:UISkin;
   
   public var equip:UISkin;
   
   public var type_text:Label;
   
   public var petData:PetData;
   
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
      this.equip.x = 103;
      this.equip.y = 2;
      this.equip.visible = false;
      addChild(this.equip);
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
      CustomToolTipManager.instance.add(this,1);
      addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
      addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
   }
   
   public function get toolTipData() : Object
   {
      return {"pet":this.petData};
   }
   
   public function get toolTipContentClass() : Class
   {
      return PetDeputQualityTip;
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
