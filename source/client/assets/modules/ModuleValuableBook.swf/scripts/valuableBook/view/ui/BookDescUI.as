package valuableBook.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   import valuableBook.bookManager.BookManager;
   import valuableBook.bookManager.PageBrower;
   
   public class BookDescUI extends UISprite
   {
      
      private var _descContianer:Sprite;
      
      private var _descBg:UISkin;
      
      private var _descTitle:Label;
      
      private var _descImg:Icon;
      
      private var _descPageBtn:PageBrower;
      
      private var _awardContainer:Sprite;
      
      private var _awardTitle:Label;
      
      private var _bellyIcon:UISkin;
      
      private var _bellyNum:Label;
      
      private var _expIcon:UISkin;
      
      private var _expNum:Label;
      
      private var _itemSlot1:Slot;
      
      private var _itemSlot2:Slot;
      
      private var _awardBtn:Button;
      
      private var _selListId:int = 0;
      
      private var _selListIsFinish:Boolean = false;
      
      private var _selListHasItem:Boolean = false;
      
      public var isGetPrizeArr:Array = [];
      
      public var getPrizeFun:Function;
      
      public function BookDescUI()
      {
         super();
         this._descBg = UIManager.getUISkin("bookDescBg");
         this.addChild(this._descBg);
         this._descTitle = new Label(Globalization.getString("valueBook.5"),TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         this._descTitle.x = 200;
         this._descTitle.y = 6;
         this.addChild(this._descTitle);
         this._descImg = new Icon();
         this._descImg.x = 28;
         this._descImg.y = 37;
         this.addChild(this._descImg);
         this._descPageBtn = new PageBrower();
         this._descPageBtn.x = 358;
         this._descPageBtn.y = 310;
         this.addChild(this._descPageBtn);
         this._descPageBtn.pageChangeFun = this.pageChangeHandler;
         this._awardContainer = new Sprite();
         this._awardContainer.y = 344;
         this.addChild(this._awardContainer);
         this._awardTitle = new Label(Globalization.getString("Globalization.11"),TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         this._awardTitle.x = 215;
         this._awardTitle.y = 2;
         this._awardContainer.addChild(this._awardTitle);
         this._bellyIcon = UIManager.getUISkin("belly");
         this._bellyIcon.x = 148;
         this._bellyIcon.y = 38;
         this._awardContainer.addChild(this._bellyIcon);
         this._bellyNum = new Label("",TextFormatLib.format_0xffe384_12px,[FilterLib.glow_0x272727]);
         this._bellyNum.x = 172;
         this._bellyNum.y = 35;
         this._awardContainer.addChild(this._bellyNum);
         this._expIcon = UIManager.getUISkin("experence");
         this._expIcon.x = 148;
         this._expIcon.y = 60;
         this._awardContainer.addChild(this._expIcon);
         this._expNum = new Label("",TextFormatLib.format_0xffe384_12px,[FilterLib.glow_0x272727]);
         this._expNum.x = 172;
         this._expNum.y = 59;
         this._awardContainer.addChild(this._expNum);
         this._itemSlot1 = new Slot();
         this._itemSlot1.x = 276;
         this._itemSlot1.y = 32;
         this._awardContainer.addChild(this._itemSlot1);
         this._itemSlot2 = new Slot();
         this._itemSlot2.x = 330;
         this._itemSlot2.y = 32;
         this._awardContainer.addChild(this._itemSlot2);
         this._awardBtn = new Button(Globalization.getString("copyPrize.22"),TextFormatLib.format_0xffb932_12px,78,UIManager.getMultiUISkin("button_big"));
         this._awardBtn.x = 196;
         this._awardBtn.y = 90;
         this._awardBtn.mouseEnabled = false;
         this._awardBtn.filters = [FilterLib.enbaleFilter];
         this._awardContainer.addChild(this._awardBtn);
      }
      
      public function setCurListData(param1:int, param2:Boolean, param3:Boolean) : void
      {
         this._selListId = param1;
         this._selListIsFinish = param2;
         this._selListHasItem = param3;
      }
      
      public function updateNodeInfo(param1:Object) : void
      {
         var _loc2_:SlotTemplete = null;
         var _loc3_:SlotTemplete = null;
         if(param1 == null)
         {
            return;
         }
         if(param1.iconUrl.legth != 0)
         {
            this._descImg.setData(UrlManager.getValuabelBookImg(param1.iconUrl[0]));
         }
         else
         {
            this._descImg.clear();
         }
         this._descPageBtn.curPage = 0;
         this._descPageBtn.maxPage = param1.iconUrl.length - 1;
         this._descPageBtn.setPageBtnStatus(param1.iconUrl);
         this._bellyNum.text = param1.belly;
         this._expNum.text = param1.experence;
         if(param1.itemId.length != 0)
         {
            _loc2_ = new SlotTemplete();
            _loc2_.tempID = param1.itemId[0];
            this._itemSlot1.setItem(_loc2_,false,false,false,false);
            if(param1.itemId.length == 2)
            {
               _loc3_ = new SlotTemplete();
               _loc3_.tempID = param1.itemId[1];
               this._itemSlot2.setItem(_loc3_,false,false,false,false);
            }
            else
            {
               this._itemSlot2.visible = false;
            }
         }
         else
         {
            this._itemSlot1.visible = false;
            this._itemSlot2.visible = false;
         }
      }
      
      private function pageChangeHandler() : void
      {
         var _loc1_:Object = BookManager.getNodeInfoById(this._selListId);
         this._descPageBtn.setPageBtnStatus(_loc1_.iconUrl);
         this._descImg.setData(UrlManager.getValuabelBookImg(_loc1_.iconUrl[this._descPageBtn.curPage]));
      }
      
      public function setAwardBtnStatus(param1:int, param2:Boolean) : void
      {
         if(this.isGetPrizeArr.indexOf(param1) == -1 && param2)
         {
            this._awardBtn.text = Globalization.getString("copyPrize.22");
            this._awardBtn.mouseEnabled = true;
            this._awardBtn.filters = [];
            this._awardBtn.addEventListener(MouseEvent.CLICK,this.getPrizeHandler);
         }
         else if(this.isGetPrizeArr.indexOf(param1) != -1)
         {
            this._awardBtn.text = Globalization.getString("copyPrize.24");
            this._awardBtn.mouseEnabled = false;
            this._awardBtn.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this._awardBtn.text = Globalization.getString("copyPrize.25");
            this._awardBtn.mouseEnabled = false;
            this._awardBtn.filters = [FilterLib.enbaleFilter];
         }
      }
      
      private function getPrizeHandler(param1:MouseEvent) : void
      {
         this.getPrizeFun && this.getPrizeFun(this._selListId,this._selListHasItem,this._selListIsFinish);
      }
   }
}

