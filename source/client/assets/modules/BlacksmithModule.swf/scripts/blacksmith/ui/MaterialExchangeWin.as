package blacksmith.ui
{
   import flash.events.Event;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class MaterialExchangeWin extends PopUpWindow
   {
      
      private var box:UIBox;
      
      private var lineNum:int = 3;
      
      private var rowNum:int = 4;
      
      private var btn_page:PageNavigator;
      
      public function MaterialExchangeWin()
      {
         super(638,346);
         setTitleImageData(AssetManager.getImgData("equipUp_exchange"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(616,286);
         _loc1_.x = 6;
         pane.addChild(_loc1_);
         this.box = new UIBox();
         this.box.lineMaxChildrenNumber = this.rowNum;
         this.box.rowMaxChildrenNumber = this.lineNum;
         this.box.lineSpace = 13;
         this.box.rowSpace = 8;
         this.box.x = 18;
         this.box.y = 12;
         pane.addChild(this.box);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 262;
         this.btn_page.y = 254;
         pane.addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         var _loc2_:int = int(XmlManager.getXml("material_exchange").children().length());
         var _loc3_:int = Math.ceil(_loc2_ / (this.lineNum * this.rowNum));
         this.btn_page.init(1,_loc3_);
         this.freshPage(1);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshPage(param1.currentPage);
      }
      
      private function freshPage(param1:int) : void
      {
         var _loc6_:MaterialRender = null;
         var _loc7_:SlotTemplete = null;
         var _loc2_:int = this.lineNum * this.rowNum;
         var _loc3_:int = param1 * _loc2_;
         var _loc4_:uint = (param1 - 1) * _loc2_;
         clearAllChild(this.box);
         var _loc5_:XMLList = XmlManager.getXml("material_exchange").children();
         while(_loc4_ < _loc3_)
         {
            if(!_loc5_[_loc4_])
            {
               break;
            }
            _loc6_ = new MaterialRender(_loc5_[_loc4_].@num);
            _loc7_ = new SlotTemplete();
            _loc7_.tempID = _loc5_[_loc4_].@aimItem;
            _loc6_.changeID = _loc5_[_loc4_].@id;
            _loc6_.st.setItem(_loc7_,false,false,false,false);
            _loc6_.itemNameTxt.text = ItemManager.getInstance().getItemTemplate(_loc5_[_loc4_].@aimItem).name;
            _loc6_.addEventListener("exChange",this.exchangeHandler);
            this.box.addChild(_loc6_);
            _loc4_++;
         }
      }
      
      private function exchangeHandler(param1:Event) : void
      {
         var changeID:int = 0;
         var xmlL:XML = null;
         var st:SlotTemplete = null;
         var hasNum:int = 0;
         var event:Event = param1;
         changeID = MaterialRender(event.currentTarget).changeID;
         xmlL = XmlManager.getXml("material_exchange").children().(@id == changeID)[0];
         st = new SlotTemplete();
         st.tempID = xmlL.@aimItem;
         hasNum = int(MainData.getInstance().bagData.userBag.numItems(xmlL.@needItem));
         PopUpCenter.addPopUp(Guid.getUID(),new ExchangeWin(st,xmlL.@needItem,xmlL.@num,xmlL.@needNum,hasNum,changeID,this.confirmChange),true,true);
      }
      
      private function confirmChange(param1:int, param2:int) : void
      {
         var xmlL:XML = null;
         var exchangeID:int = param1;
         var changeNum:int = param2;
         xmlL = XmlManager.getXml("material_exchange").children().(@id == exchangeID)[0];
         if(MainData.getInstance().bagData.userBag.checkBagIsFull([{
            "itemTempId":int(xmlL.@aimItem),
            "num":changeNum * int(xmlL.@num)
         }]))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasure.23"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_MATERIAL_EXCHANGE,{
            "num":changeNum,
            "exchange_id":exchangeID
         });
      }
   }
}

import flash.events.Event;
import flash.events.MouseEvent;
import game.manager.UIManager;
import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.button.Button;
import mmo.ui.control.label.Label;
import mmo.ui.control.slot.Slot;
import util.Globalization;

class MaterialRender extends UISprite
{
   
   public var st:Slot;
   
   public var itemNameTxt:Label;
   
   public var btn_change:Button;
   
   public var changeID:int;
   
   public function MaterialRender(param1:int)
   {
      super();
      var _loc2_:UISkin = UIManager.getUISkin("descBorder");
      _loc2_.setSize(142,70);
      addChild(_loc2_);
      this.st = new Slot();
      this.st.x = 7;
      this.st.y = 8;
      addChild(this.st);
      var _loc3_:Label = new Label(param1.toString(),TextFormatLib.format_0xFFFFFF_12px);
      _loc3_.autoSize = "right";
      _loc3_.x = 7;
      _loc3_.y = this.st.height - 12;
      _loc3_.width = this.st.width;
      _loc3_.mouseEnabled = false;
      addChild(_loc3_);
      var _loc4_:UISkin = UIManager.getUISkin("split_line2");
      _loc4_.width = 85;
      _loc4_.x = 55;
      _loc4_.y = 27;
      addChild(_loc4_);
      this.itemNameTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false);
      this.itemNameTxt.autoSize = "center";
      this.itemNameTxt.x = 54;
      this.itemNameTxt.y = 6;
      this.itemNameTxt.width = 78;
      addChild(this.itemNameTxt);
      this.btn_change = new Button(Globalization.getString("equipmentExchange.5"),TextFormatLib.format_0xFFB932_12px,52,UIManager.getMultiUISkin("button_big"));
      this.btn_change.x = 71;
      this.btn_change.y = 33;
      addChild(this.btn_change);
      this.btn_change.addEventListener(MouseEvent.CLICK,this.changeHandler);
   }
   
   private function changeHandler(param1:MouseEvent) : void
   {
      if(PackPassWordLockDataManager.getInstance().popUpLockWindow())
      {
         return;
      }
      dispatchEvent(new Event("exChange"));
   }
}
