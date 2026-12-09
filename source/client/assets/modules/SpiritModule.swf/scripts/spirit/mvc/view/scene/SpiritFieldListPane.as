package spirit.mvc.view.scene
{
   import com.greensock.TweenMax;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.spirit.SpiritData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import spirit.mvc.event.SpiritEvent;
   import spirit.mvc.mc.SpiritFieldListMC;
   
   public class SpiritFieldListPane extends UISprite
   {
      
      public var PANE_DEF_HEIGHT:uint = 116;
      
      private const PAGE_PER_NUM:uint = 6;
      
      private const SPACE:uint = 10;
      
      private var BTN_DEF_Y:int = 0;
      
      private var SPIRITLIST_DEF_HEIGHT:int = 0;
      
      private var SPIRITLIST_DEF_Y:int = 0;
      
      public var btn_hide:ImgButton;
      
      public var btn_show:ImgButton;
      
      public var spiritListMc:SpiritFieldListMC;
      
      private var infoMCList:Vector.<SpiritInfoSlot>;
      
      private var spiritDataList:Array;
      
      private var currentPage:uint;
      
      private var selectedPos:int;
      
      private var _selectSpiritUid:String = "";
      
      private var canUseSlot:uint = 0;
      
      private var maxSlot:uint = 0;
      
      public function SpiritFieldListPane()
      {
         super();
         this.infoMCList = new Vector.<SpiritInfoSlot>();
         this.spiritDataList = [];
         this.spiritListMc = new SpiritFieldListMC();
         addChild(this.spiritListMc);
         this.btn_hide = new ImgButton(UIManager.getMultiUISkin("btn_bigDown"));
         this.btn_hide.buttonMode = true;
         this.btn_hide.x = (this.spiritListMc.width - this.btn_hide.width) * 0.5;
         addChild(this.btn_hide);
         this.btn_show = new ImgButton(UIManager.getMultiUISkin("btn_bigUp"));
         this.btn_show.buttonMode = true;
         this.btn_show.visible = false;
         this.btn_show.x = (this.spiritListMc.width - this.btn_show.width) * 0.5;
         addChild(this.btn_show);
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         this.btn_show.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         this.BTN_DEF_Y = 0;
         this.btn_hide.y = this.btn_show.y = this.BTN_DEF_Y;
         this.SPIRITLIST_DEF_HEIGHT = this.spiritListMc.height;
         this.SPIRITLIST_DEF_Y = this.BTN_DEF_Y + this.btn_hide.height - 4;
         this.PANE_DEF_HEIGHT = this.SPIRITLIST_DEF_Y + this.SPIRITLIST_DEF_HEIGHT - 7;
         this.spiritListMc.x = 0;
         this.spiritListMc.y = this.SPIRITLIST_DEF_Y;
         this.spiritListMc.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this.initSpiritList();
      }
      
      private function hidePanel_Handler(param1:MouseEvent) : void
      {
         this.btn_hide.removeEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
         TweenMax.allTo([this.btn_hide],0.2,{"y":this.PANE_DEF_HEIGHT - this.btn_show.height});
         TweenMax.allTo([this.spiritListMc],0.2,{
            "y":this.PANE_DEF_HEIGHT,
            "onComplete":this.tweenHidePanel
         });
      }
      
      private function showPanel_Handler(param1:MouseEvent) : void
      {
         this.btn_show.removeEventListener(MouseEvent.CLICK,this.showPanel_Handler);
         TweenMax.allTo([this.btn_show],0.2,{"y":this.BTN_DEF_Y});
         TweenMax.allTo([this.spiritListMc],0.2,{
            "y":this.SPIRITLIST_DEF_Y,
            "onComplete":this.tweenShowPanel
         });
      }
      
      private function tweenHidePanel() : void
      {
         this.btn_hide.visible = false;
         this.btn_show.y = this.btn_hide.y;
         this.btn_show.visible = true;
         this.btn_show.addEventListener(MouseEvent.CLICK,this.showPanel_Handler);
      }
      
      private function tweenShowPanel() : void
      {
         this.btn_show.visible = false;
         this.btn_hide.y = this.btn_show.y;
         this.btn_hide.visible = true;
         this.btn_hide.addEventListener(MouseEvent.CLICK,this.hidePanel_Handler);
      }
      
      private function initSpiritList() : void
      {
         var _loc2_:SpiritInfoSlot = null;
         this.spiritListMc.geniusList.lineMaxChildrenNumber = this.PAGE_PER_NUM;
         this.spiritListMc.geniusList.rowMaxChildrenNumber = 1;
         this.spiritListMc.geniusList.rowSpace = this.SPACE;
         var _loc1_:uint = 0;
         while(_loc1_ < this.PAGE_PER_NUM)
         {
            _loc2_ = new SpiritInfoSlot();
            _loc2_.visible = false;
            this.spiritListMc.geniusList.addChild(_loc2_);
            this.infoMCList.push(_loc2_);
            _loc2_.btn_add.addEventListener(MouseEvent.CLICK,this.openForestSlot_Handler);
            _loc2_.addEventListener(MouseEvent.CLICK,this.click_Handler);
            _loc1_++;
         }
      }
      
      private function openForestSlot_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new SpiritEvent(SpiritEvent.SPIRIT_OPEN_FORESTSLOT));
      }
      
      private function click_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.infoMCList.indexOf(param1.currentTarget);
         var _loc3_:int = (this.currentPage - 1) * this.PAGE_PER_NUM + _loc2_;
         if(_loc3_ < 0 || !this.spiritDataList[_loc3_])
         {
            return;
         }
         this.selectSpiritPos(_loc3_);
         dispatchEvent(new DataEvent(DataEvent.DATA,false,false,this._selectSpiritUid));
      }
      
      private function selectSpiritPos(param1:int) : void
      {
         if(param1 < 0 || !this.spiritDataList[param1])
         {
            return;
         }
         var _loc2_:int = (this.currentPage - 1) * this.PAGE_PER_NUM;
         if(param1 < _loc2_ || param1 >= _loc2_ + this.PAGE_PER_NUM)
         {
            return;
         }
         this.infoMCList[this.selectedPos % this.PAGE_PER_NUM].setSelect(false);
         this.selectedPos = param1;
         this.infoMCList[param1 % this.PAGE_PER_NUM].setSelect(true);
         this._selectSpiritUid = SpiritData(this.spiritDataList[param1]).uid;
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.currentPage = param1.currentPage;
         this.refreshPageData();
      }
      
      private function refreshPageData() : void
      {
         var _loc3_:uint = 0;
         var _loc4_:SpiritData = null;
         var _loc5_:SpiritInfoSlot = null;
         var _loc1_:int = 0;
         var _loc2_:uint = 0;
         while(_loc2_ < this.PAGE_PER_NUM)
         {
            _loc3_ = (this.currentPage - 1) * this.PAGE_PER_NUM + _loc2_;
            _loc4_ = this.spiritDataList[_loc3_];
            _loc5_ = this.infoMCList[_loc2_];
            _loc5_.clearInfo();
            _loc5_.visible = true;
            if(_loc4_)
            {
               this.setInfoSlotData(this.infoMCList[_loc2_],_loc4_);
            }
            else if(_loc3_ < this.canUseSlot)
            {
               _loc5_.setLock(false);
            }
            else if(_loc3_ < this.maxSlot && _loc3_ < this.canUseSlot + 1)
            {
               _loc5_.setLock(true);
            }
            else
            {
               _loc5_.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function setInfoSlotData(param1:SpiritInfoSlot, param2:SpiritData) : void
      {
         if(!param1)
         {
            return;
         }
         param1.name = param2.id;
         param1.head.setData(UrlManager.getPetIconUrl(param2.icon));
      }
      
      public function setData(param1:Array, param2:int, param3:int, param4:Boolean = true) : void
      {
         if(param4)
         {
            this.currentPage = 1;
         }
         this.updateData(param1,param2,param3);
      }
      
      private function updateData(param1:Array, param2:int, param3:int) : void
      {
         param1 && (this.spiritDataList = param1);
         this.canUseSlot = param2;
         this.maxSlot = param3;
         var _loc4_:int = Math.min(param2 + 1,param3);
         this.spiritListMc.pageBtn.init(this.currentPage,Math.ceil(_loc4_ / this.PAGE_PER_NUM));
         this.refreshPageData();
      }
      
      public function selectSpiritBySpiritUid(param1:String) : void
      {
         var _loc2_:int = this.findIndexBySpiritUid(param1);
         if(_loc2_ < 0)
         {
            return;
         }
         this.currentPage = _loc2_ / this.PAGE_PER_NUM + 1;
         this.refreshPageData();
         this.selectSpiritPos(_loc2_);
      }
      
      private function findIndexBySpiritUid(param1:String) : int
      {
         var _loc2_:int = int(this.spiritDataList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.spiritDataList[_loc3_])
            {
               if(SpiritData(this.spiritDataList[_loc3_]).uid == param1)
               {
                  return _loc3_;
               }
            }
            _loc3_++;
         }
         return -1;
      }
   }
}

import flash.events.MouseEvent;
import game.manager.UIManager;
import mmo.ui.container.Icon;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.button.ImgButton;
import mmo.ui.control.label.Label;

class SpiritInfoSlot extends UISprite
{
   
   public var head:Icon;
   
   public var txt_name:Label;
   
   private var bg:UISkin;
   
   public var btn_add:ImgButton;
   
   private var overbg:UISkin;
   
   private var selectbg:UISkin;
   
   private var _isLock:Boolean;
   
   public function SpiritInfoSlot()
   {
      super();
      this.bg = UIManager.getUISkin("formation_bg");
      this.bg.setSize(50,50);
      addChild(this.bg);
      this.btn_add = new ImgButton(UIManager.getMultiUISkin("btn_addGreen"));
      this.btn_add.buttonMode = true;
      this.btn_add.x = this.btn_add.y = 4;
      addChild(this.btn_add);
      this.head = new Icon();
      addChild(this.head);
      this.overbg = UIManager.getUISkin("focus_general");
      this.overbg.setSize(46,46);
      this.overbg.x = 2;
      this.overbg.y = 2;
      addChild(this.overbg);
      this.selectbg = UIManager.getUISkin("selected_general");
      this.selectbg.setSize(54,54);
      this.selectbg.x = -2;
      this.selectbg.y = -2;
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
      this.name = "";
      this.head.clear();
      this.overbg.visible = false;
      this.setLock(false);
      this.setSelect(false);
   }
   
   public function setLock(param1:Boolean) : void
   {
      this.btn_add.visible = param1;
   }
   
   public function setSelect(param1:Boolean) : void
   {
      if(param1)
      {
         addChild(this.selectbg);
      }
      else
      {
         this.selectbg.parent && removeChild(this.selectbg);
      }
   }
}
