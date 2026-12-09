package astrolabe.mediator
{
   import astrolabe.view.AstrolabeReset;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.ParaEvent;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class AstrolabeResetMediator extends PirateMediator
   {
      
      public static const NAME:String = "AstrolabeResetMediator";
      
      private var ui:AstrolabeReset;
      
      private var resetId:int;
      
      private var configs:Array;
      
      private var selectedData:Object;
      
      public function AstrolabeResetMediator(param1:String = null, param2:Object = null)
      {
         var _loc5_:* = undefined;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         super(NAME,param2);
         this.ui = param2 as AstrolabeReset;
         this.ui.showHander = this.showHander;
         var _loc3_:Array = [XmlManager.starstone.starstone.@resetCostConfig1,XmlManager.starstone.starstone.@resetCostConfig2,XmlManager.starstone.starstone.@resetCostConfig3];
         this.configs = [];
         var _loc4_:int = 0;
         for each(_loc5_ in _loc3_)
         {
            _loc6_ = _loc5_.toString();
            if(_loc6_ != "")
            {
               _loc7_ = _loc6_.split("|");
               if(_loc7_.length == 3)
               {
                  this.configs.push({
                     "dataIndex":_loc4_,
                     "index":++_loc4_,
                     "goodsId":_loc7_[0],
                     "needCount":_loc7_[1],
                     "needGold":_loc7_[2],
                     "selectedIndex":0
                  });
               }
            }
         }
         this.selectedData = this.configs[0];
         this.ui.list.addItems(this.configs);
         this.ui.addEventListener(AstrolabeReset.ASTROLABE_RESET_RADIO_CHECK,this.onCheck);
         this.ui.confirm.addEventListener(MouseEvent.CLICK,this.onConfirm);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this.ui = null;
      }
      
      protected function onCheck(param1:ParaEvent) : void
      {
         this.selectedData = param1.para;
      }
      
      protected function onConfirm(param1:MouseEvent) : void
      {
         var _loc7_:Point = null;
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(this.selectedData.goodsId.toString());
         var _loc3_:Boolean = false;
         var _loc4_:String = null;
         var _loc5_:uint = uint(ItemQualityInfo.getQualityColor(_loc2_.quality));
         var _loc6_:String = MessageReceive.parseColor(_loc5_);
         if(MainData.getInstance().bagData.userBag.numItems(int(this.selectedData.goodsId)) < this.selectedData.needCount)
         {
            _loc3_ = true;
            _loc4_ = StringUtil.substitute(Globalization.getString("Astrolabe.label.err1"),_loc2_.name,_loc6_);
         }
         else if(MainData.getInstance().userData.gold_num < this.selectedData.needGold)
         {
            _loc3_ = true;
            _loc4_ = StringUtil.substitute(Globalization.getString("Astrolabe.label.err2"));
         }
         if(_loc3_)
         {
            _loc7_ = new Point(Core.stgW >> 1,Core.stgH >> 1);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc4_,
               "point":_loc7_
            });
            return;
         }
         sendNotification(NoticeConst.CS_ASTROLABE_RESET_TALEN_AST,this.selectedData);
         this.ui.close();
      }
      
      private function showHander(param1:* = null) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:* = 0;
         for each(_loc3_ in this.configs)
         {
            _loc3_.selectedIndex = this.selectedData.dataIndex;
            this.ui.list.updateItem(_loc2_++,_loc3_);
         }
      }
   }
}

