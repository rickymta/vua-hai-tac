package strengthen.mvc.view
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.Environment;
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.Equipment;
   import game.items.framework.templates.Template_Equipment;
   import game.xmlParsers.strengthen.IStrengthenParams;
   import game.xmlParsers.strengthen.StrengthenManager;
   import mmo.ext.color.ColorLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.SlotItem;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import strengthen.mvc.view.mc.StrengthenInfoMC;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class StrengthenShowInfoPanel extends UISprite
   {
      
      public static const EQUIP_SPEED:String = "speed";
      
      public static const EQUIP_DROPGRADE:String = "dropGrade";
      
      public static const EQUIP_STRENGTHEN:String = "strengthen";
      
      public static const MAX_STRENGTHENRATE:String = "maxStrengthenRate";
      
      public static const UNFREEZE:String = "unFreeze";
      
      private var infoMC:StrengthenInfoMC;
      
      private var timer:Timer;
      
      private var isFreeze:Boolean;
      
      private var cdEndTime:int;
      
      private var reinforce_level:int;
      
      private var costGold:int;
      
      public function StrengthenShowInfoPanel()
      {
         super();
         this.infoMC = new StrengthenInfoMC();
         addChild(this.infoMC);
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         this.infoMC.btn_select.addEventListener(MouseEvent.CLICK,this.selectSuccess_Handler,false,100);
         this.infoMC.btn_strengthen.addEventListener(MouseEvent.CLICK,this.strengthen_Handler);
         this.infoMC.btn_cd.addEventListener(MouseEvent.CLICK,this.speedStrengthenComp_Handler);
         this.infoMC.btn_cd.setToolTip(Globalization.getString("Strengthen.47"));
         this.infoMC.btn_suoding.addEventListener(MouseEvent.CLICK,this.suodingStrengthenRate_Handler);
         this.infoMC.btn_suoding.visible = false;
      }
      
      private function suodingStrengthenRate_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(MAX_STRENGTHENRATE));
      }
      
      private function timerChange_Handler(param1:TimerEvent) : void
      {
         var _loc2_:int = this.cdEndTime - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ <= 0)
         {
            this.infoMC.btn_cd.visible = false;
            this.infoMC.txt_cdTime.text = "";
            this.isFreeze = false;
            dispatchEvent(new Event(UNFREEZE));
            this.timer.stop();
            this.timer.reset();
         }
         else
         {
            this.infoMC.txt_cdTime.text = CountTimer.formatTime(_loc2_,CountTimer.showType_hour_minutes_seconds);
         }
      }
      
      private function speedStrengthenComp_Handler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event(EQUIP_SPEED));
      }
      
      private function strengthen_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.infoMC.btn_select.isCheck)
         {
            _loc2_ = this.costGold;
         }
         else
         {
            _loc2_ = 0;
         }
         dispatchEvent(new DataEvent(EQUIP_STRENGTHEN,false,false,_loc2_.toString()));
      }
      
      private function selectSuccess_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(this.infoMC.btn_select.isCheck)
         {
            this.infoMC.btn_select.isCheck = false;
         }
         else
         {
            this.infoMC.btn_select.isCheck = true;
         }
      }
      
      public function setData(param1:Equipment) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc2_:IStrengthenParams = StrengthenManager.getStrengthenParams(param1);
         this.infoMC.txt_cost.text = _loc2_.needBely.toString();
         this.infoMC.txt_sell.text = param1.sellNum + "";
         this.reinforce_level = param1.reinforce_level > 10 ? 10 : int(param1.reinforce_level);
         this.infoMC.txt_name.text = param1.name;
         this.infoMC.txt_foreLv.text = param1.reinforce_level > 0 ? "+" + param1.reinforce_level : "";
         switch(Template_Equipment(param1.template).type)
         {
            case EquipmentsType.WEAPON:
               _loc3_ = int(Template_Equipment(param1.template).basePhyAtt);
               _loc4_ = int(param1.getStrengthenPhyAtt());
               _loc5_ = Globalization.wuligongji;
               break;
            case EquipmentsType.RING:
               _loc3_ = int(Template_Equipment(param1.template).baseKilAtt);
               _loc4_ = int(param1.getStrengthenKilAtt());
               _loc5_ = Globalization.bishagongji;
               break;
            case EquipmentsType.BOOK:
               _loc3_ = int(Template_Equipment(param1.template).baseMagAtt);
               _loc4_ = int(param1.getStrengthenMagAtt());
               _loc5_ = Globalization.mofagongji;
               break;
            case EquipmentsType.CLOTHES:
               _loc3_ = int(Template_Equipment(param1.template).basePhyDef);
               _loc4_ = int(param1.getStrengthenPhyDef());
               _loc5_ = Globalization.wulifangyu;
               break;
            case EquipmentsType.HAT:
               _loc3_ = int(Template_Equipment(param1.template).baseMagDef);
               _loc4_ = int(param1.getStrengthenMagDef());
               _loc5_ = Globalization.mofafangyu;
               break;
            case EquipmentsType.CLOAK:
               _loc3_ = int(Template_Equipment(param1.template).baseKilDef);
               _loc4_ = int(param1.getStrengthenKilDef());
               _loc5_ = Globalization.bishafangyu;
               break;
            case EquipmentsType.NECKLACE:
               _loc5_ = "";
               _loc3_ = 0;
               _loc4_ = 0;
         }
         this.infoMC.fun_label.htmlText = _loc5_ + "  " + (_loc3_ != 0 ? _loc3_ : "") + " ";
         this.infoMC.fun_txt.text = _loc4_ > 0 ? "+" + _loc4_ : "";
         this.infoMC.life_label.htmlText = Globalization.shengming + Template_Equipment(param1.template).baseLife + " ";
         this.infoMC.life_txt.text = param1.getStrengthenLife() > 0 ? "+" + param1.getStrengthenLife() : "";
         var _loc6_:SlotItem = new SlotItem();
         _loc6_.item = param1;
         this.infoMC.itemIcon.setItem(_loc6_,false,false,false,false);
      }
      
      public function clearInfo() : void
      {
         this.infoMC.txt_cost.text = "";
         this.infoMC.txt_sell.text = "";
         this.infoMC.txt_name.text = "";
         this.infoMC.txt_foreLv.text = "";
         this.infoMC.fun_label.htmlText = "";
         this.infoMC.fun_txt.text = "";
         this.infoMC.life_label.htmlText = "";
         this.infoMC.life_txt.text = "";
         this.infoMC.itemIcon.clearInfo();
      }
      
      public function refreshStrengthenRate(param1:int, param2:Boolean, param3:Boolean, param4:Boolean) : void
      {
         this.infoMC.strengthenMC.visible = !param2;
         this.infoMC.btn_strengthen.y = param2 || !param3 ? 360 : 340;
         this.infoMC.btn_suoding.visible = !param2 && param3;
         param1 = param2 ? 100 : param1;
         this.infoMC.rate_txt.text = param1 + "%";
         this.infoMC.strengthenMC.visible = !param2;
         this.infoMC.fullStren_label.visible = param2;
         if(param2)
         {
            this.infoMC.rate_txt.textColor = ColorLib.green;
         }
         else if(param4)
         {
            this.infoMC.rate_txt.textColor = ColorLib.green;
         }
         else
         {
            this.infoMC.rate_txt.textColor = ColorLib.red;
         }
         this.infoMC.proBar.updateProgressByVal(param1,100);
         if(param1 < Environment.minStrengthenProbability)
         {
            this.costGold = 100 - Environment.minStrengthenProbability;
         }
         else
         {
            this.costGold = 100 - param1;
         }
         this.infoMC.txt_selectCost.text = StringUtil.substitute(Globalization.xiaohaojinbi,this.costGold);
      }
      
      public function refreshStrengthenCD(param1:int, param2:int) : void
      {
         this.cdEndTime = param1;
         var _loc3_:int = param1 - TimeManager.getInstance().getTime() / 1000;
         this.isFreeze = Boolean(param2);
         if(_loc3_ <= 0)
         {
            this.infoMC.btn_cd.visible = false;
            this.infoMC.txt_cdTime.text = "";
            this.timer.stop();
            this.timer.reset();
         }
         else
         {
            this.infoMC.btn_cd.visible = true;
            this.infoMC.txt_cdTime.text = CountTimer.formatTime(_loc3_,CountTimer.showType_hour_minutes_seconds);
            this.timer.start();
         }
         if(this.isFreeze)
         {
            this.infoMC.txt_cdTime.textColor = ColorLib.red;
         }
         else
         {
            this.infoMC.txt_cdTime.textColor = ColorLib.color_FFB932;
         }
      }
      
      override public function dispose() : void
      {
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         this.timer = null;
         super.dispose();
      }
   }
}

