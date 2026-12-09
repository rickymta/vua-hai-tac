package astrolabe.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.ParaEvent;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class AstrolabeResetItem extends ItemRender
   {
      
      private var radio:RadioButton;
      
      private var label:Label;
      
      private var index:int;
      
      private var line:UISkin;
      
      public function AstrolabeResetItem()
      {
         super();
         this.mouseChildren = false;
         this.addEventListener(MouseEvent.CLICK,this.onClick);
         this.radio = addChild(new RadioButton("",null,"AstrolabeResetItemRadio")) as RadioButton;
         this.radio.x = 5;
         this.radio.y = 5;
         this.label = addChild(new Label()) as Label;
         this.label.x = 30;
         this.label.y = 5;
         this.line = addChild(UIManager.getUISkin("line2")) as UISkin;
         this.line.x = 5;
         this.line.y = 26;
         this.line.setSize(290,2);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.radio.isCheck = true;
         if(this.radio.isCheck)
         {
            dispatchEvent(new ParaEvent(AstrolabeReset.ASTROLABE_RESET_RADIO_CHECK,data,true));
         }
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         var _loc8_:String = null;
         var _loc9_:IBasicInterface = null;
         var _loc10_:uint = 0;
         var _loc11_:String = null;
         super.setData(param1,param2);
         this.index = param1.index;
         var _loc3_:String = "";
         if(int(param1.needCount) > 0)
         {
            _loc6_ = int(MainData.getInstance().bagData.userBag.numItems(int(param1.goodsId)));
            _loc7_ = _loc6_ < int(param1.needCount);
            _loc8_ = _loc7_ ? "#ff0000" : "#00ff00";
            _loc9_ = ItemManager.getInstance().getItemTemplate(param1.goodsId.toString());
            _loc10_ = uint(ItemQualityInfo.getQualityColor(_loc9_.quality));
            _loc11_ = MessageReceive.parseColor(_loc10_);
            _loc3_ = StringUtil.substitute(Globalization.getString("Astrolabe.label.resetWin.itemcost2"),_loc9_.name,_loc6_,param1.needCount,_loc8_,_loc11_);
         }
         var _loc4_:String = "";
         if(int(param1.needGold) > 0)
         {
            _loc4_ = " " + StringUtil.substitute(Globalization.getString("Astrolabe.label.resetWin.itemcost3"),param1.needGold);
         }
         var _loc5_:String = StringUtil.substitute(Globalization.getString("Astrolabe.label.resetWin.itemcost1"),_loc3_ + _loc4_);
         this.label.htmlText = _loc5_;
         this.radio.isCheck = false;
         if(param1.dataIndex == param1.selectedIndex)
         {
            this.radio.isCheck = true;
         }
      }
   }
}

