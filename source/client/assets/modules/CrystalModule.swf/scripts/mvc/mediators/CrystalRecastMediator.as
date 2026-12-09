package mvc.mediators
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.bag.BagData;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Equipment;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.SlotItem;
   import mvc.commands.CrystalCommand;
   import mvc.view.CrystalRecastWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CrystalRecastMediator extends PirateMediator
   {
      
      public static const NAME:String = "CrystalRecastMediator";
      
      public function CrystalRecastMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
         this.getView().ui.mainslot.addEventListener(DataEvent.DATA,this.dragItemExchange);
         this.getView().ui.btn_change.addEventListener(MouseEvent.CLICK,this.btn_changeHandler);
      }
      
      private function btn_changeHandler(param1:MouseEvent) : void
      {
         var id:int = 0;
         var event:MouseEvent = param1;
         if(this.getView().costGold > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("CrystalRecast.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         id = this.getView().itemId;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("CrystalRecast.2"),this.getView().costGold),function():void
         {
            sendNotification(NoticeConst.CS_CRYSTALEQUIPPANEL,id);
         },null,0,true);
      }
      
      private function dragItemExchange(param1:DataEvent) : void
      {
         var _loc2_:int = int(param1.data.split("_")[1]);
         var _loc3_:Item = this.getItemsByCondition(_loc2_);
         this.getView().setMianSlotData(_loc3_,_loc3_.item_num);
      }
      
      public function getItemsByCondition(param1:int) : Item
      {
         var _loc4_:Item = null;
         var _loc5_:int = 0;
         var _loc6_:* = undefined;
         var _loc2_:Array = [];
         var _loc3_:BagData = MainData.getInstance().bagData.userBag;
         for each(_loc4_ in _loc3_.listGridItems())
         {
            if(_loc4_.template is Template_Equipment && Equipment(_loc4_).gildlevel > 0)
            {
               _loc6_ = _loc4_.template;
               _loc2_.push(_loc4_);
            }
         }
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            if(Equipment(_loc2_[_loc5_]).item_id == param1)
            {
               return _loc2_[_loc5_];
            }
            _loc5_++;
         }
         return null;
      }
      
      public function show(param1:Object) : void
      {
         this.getView().x = 345;
         this.getView().y = 123;
         this.getView().ui.clearInfo();
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_CRYSTALEQUIPPANEL);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_CRYSTALEQUIPPANEL,CrystalCommand);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CS_UPDATECRYSTALPANEL,NoticeConst.SC_CRYSTALEQUIPPANEL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Item = null;
         var _loc3_:Array = null;
         switch(param1.getName())
         {
            case NoticeConst.CS_UPDATECRYSTALPANEL:
               _loc2_ = SlotItem(param1.getBody()).item;
               this.getView().setMianSlotData(_loc2_,_loc2_.item_num);
               break;
            case NoticeConst.SC_CRYSTALEQUIPPANEL:
               this.getView().playExchangeMC();
               _loc3_ = [];
               _loc3_.push({
                  "tempId":120015,
                  "point":new Point(this.getView().ui.x + 393,this.getView().ui.y + 253)
               });
               _loc3_.push({
                  "tempId":int(Equipment(this.getView().itemCrtstal).template.namespace1::id),
                  "point":new Point(this.getView().ui.x + 620,this.getView().ui.y + 253)
               });
               sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
                  "itemInfo":_loc3_,
                  "bagPoint":new Point(Core.stgW - 320,40)
               });
               Equipment(this.getView().itemCrtstal).gildlevel = 0;
               sendNotification(NoticeConst.CS_UPDATEBAGINFO);
               this.getView().ui.clearInfo();
         }
      }
      
      public function getView() : CrystalRecastWindow
      {
         return this.viewComponent as CrystalRecastWindow;
      }
   }
}

namespace namespace1 = "game.items.framework.interfaces:IBasicInterface";
