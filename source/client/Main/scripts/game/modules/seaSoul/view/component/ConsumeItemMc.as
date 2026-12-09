package game.modules.seaSoul.view.component
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ConsumeItemMc extends Sprite
   {
      
      private var _itemIcon:Icon;
      
      private var _itemName:Label;
      
      private var _consumeLabel:Label;
      
      public function ConsumeItemMc()
      {
         super();
         this._itemIcon = new Icon();
         this.addChild(this._itemIcon);
         this._itemName = new Label("",TextFormatLib.format_0xFFB932_14px_center);
         this._itemName.x = 54;
         this._itemName.y = 12;
         this.addChild(this._itemName);
         this._consumeLabel = new Label("",TextFormatLib.format_0xb3fcff_18px);
         this._consumeLabel.x = 130;
         this._consumeLabel.y = 10;
         this.addChild(this._consumeLabel);
      }
      
      public static function parseColor(param1:uint) : String
      {
         return "#" + param1.toString(16);
      }
      
      private function getItemColorName(param1:int) : String
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.toString());
         var _loc3_:String = parseColor(ItemQualityInfo.getQualityColor(_loc2_.quality));
         return "<font color=\'" + _loc3_ + "\'>" + _loc2_.name + "</font>";
      }
      
      public function updateData(param1:int, param2:int) : void
      {
         var myNum:int;
         var itemTemp:IBasicInterface = null;
         var onRollHandler:Function = null;
         var tempId:int = param1;
         var consumeNum:int = param2;
         onRollHandler = function(param1:MouseEvent):void
         {
            var _loc2_:Point = null;
            switch(param1.type)
            {
               case MouseEvent.ROLL_OVER:
                  IconInfoMC.setContent(itemTemp);
                  _loc2_ = _itemIcon.localToGlobal(new Point(48,0));
                  IconInfoMC.show(_loc2_,0);
                  break;
               case MouseEvent.ROLL_OUT:
                  IconInfoMC.hide();
            }
         };
         var temp:IBasicInterface = ItemManager.getInstance().getItemTemplate(String(tempId));
         var iconUrl:String = temp.itemSmall;
         this._itemIcon.setData("bitmaps/" + iconUrl);
         this._itemName.htmlText = this.getItemColorName(tempId);
         myNum = MainData.getInstance().bagData.userBag.numItems(tempId);
         this._consumeLabel.text = StringUtil.substitute(Globalization.getString("petSys.10"),myNum,consumeNum);
         this._itemIcon.addEventListener(MouseEvent.ROLL_OVER,onRollHandler);
         this._itemIcon.addEventListener(MouseEvent.ROLL_OUT,onRollHandler);
         itemTemp = ItemManager.getInstance().getItemTemplate(String(tempId));
      }
   }
}

