package scorechangegoods.view
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import scorechangegoods.proxy.ChangeGoodsProxy;
   import util.Globalization;
   
   public class ChangeGoodsShopListItem extends ItemRender
   {
      
      private var bg:UISkin;
      
      private var line:UISkin;
      
      private var nameLabel:DisplayObject;
      
      private var valueLabel:DisplayObject;
      
      private var btn:Button;
      
      private var goodsId:int;
      
      private var iconParent:DisplayObjectContainer;
      
      private var goodsBg:UISkin;
      
      public function ChangeGoodsShopListItem()
      {
         super();
         this.bg = addChild(UIManager.getUISkin("bg_hero_normal")) as UISkin;
         this.bg.setSize(135,62);
         this.line = addChild(UIManager.getUISkin("line2")) as UISkin;
         this.line.x = 50;
         this.line.y = 27;
         this.line.setSize(77,2);
         this.valueLabel = addChild(new Label("test2",TextFormatLib.format_0x00FF00_12px)) as Label;
         this.valueLabel.x = 80;
         this.valueLabel.y = 8;
         this.iconParent = addChild(new Sprite()) as Sprite;
         this.iconParent.x = 5;
         this.iconParent.y = 3;
         this.btn = addChild(new Button(Globalization.getString("change.4"),null,56,UIManager.getMultiUISkin("button_big"))) as Button;
         this.btn.x = 65;
         this.btn.y = 33;
         this.btn.setSize(54,28);
         this.btn.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:ChangeGoodsProxy = AppFacade.instance.retrieveProxy(ChangeGoodsProxy.NAME) as ChangeGoodsProxy;
         var _loc3_:ShopExchangeDetailWin = new ShopExchangeDetailWin();
         _loc3_.setExchangeData(data.goodsId,data.value,_loc2_.point);
         PopUpCenter.addPopUp("ChangeGoodsInput",_loc3_,true,true,data);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1);
         (this.valueLabel as Label).text = param1.value;
         this.goodsId = int(param1.goodsId);
         var _loc3_:Slot = new Slot();
         var _loc4_:SlotTemplete = new SlotTemplete();
         _loc4_.tempID = this.goodsId;
         _loc3_.setItem(_loc4_);
         while(this.iconParent.numChildren)
         {
            this.iconParent.removeChildAt(0);
         }
         this.iconParent.addChild(_loc3_);
      }
   }
}

