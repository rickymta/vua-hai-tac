package pet.mvc.mc
{
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.pet.PetData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   
   public class DeputPetSlot extends UISprite implements IToolTipAble
   {
      
      public var icon:Icon;
      
      public var selectbg:UISkin;
      
      public var _petDt:PetData;
      
      private var _enable:Boolean;
      
      private var overbg:UISkin;
      
      public var lock:UISkin;
      
      public var data:PetData;
      
      public function DeputPetSlot(param1:UISkin = null)
      {
         super();
         this.buttonMode = true;
         var _loc2_:UISkin = param1 ? param1 : UIManager.getUISkin("formation_bg");
         _loc2_.setSize(50,50);
         addChild(_loc2_);
         this.icon = new Icon();
         addChild(this.icon);
         this.lock = UIManager.getUISkin("lock");
         this.lock.x = 14;
         this.lock.y = 14;
         this.lock.visible = false;
         addChild(this.lock);
         CustomToolTipManager.instance.add(this,1);
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      public function get showToolTip() : Boolean
      {
         return true;
      }
      
      public function get toolTipData() : Object
      {
         return {"pet":this._petDt};
      }
      
      public function get toolTipContentClass() : Class
      {
         return PetDeputQualityTip;
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         this.overbg = this.overbg || UIManager.getUISkin("focus_general");
         this.overbg.setSize(50,50);
         this.overbg.parent || addChild(this.overbg);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.overbg && this.overbg.parent && removeChild(this.overbg);
      }
      
      public function setData(param1:PetData, param2:Boolean) : void
      {
         this._petDt = param1;
         this.data = param1;
         this.name = param1.id;
         this.icon.setData(UrlManager.getPetIconUrl(param1.icon));
         if(param1.lock == 0)
         {
            this.lock.visible = false;
         }
         else
         {
            this.lock.visible = true;
         }
      }
      
      public function set enable(param1:Boolean) : void
      {
         this._enable = param1;
         if(param1)
         {
            this.icon.filters = [];
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this);
         }
         else
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this,MouseEvent.CLICK);
            this.icon.filters = [FilterLib.enbaleFilter];
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(param1)
         {
            this.selectbg = this.selectbg || UIManager.getUISkin("selected_general");
            this.selectbg.setSize(58,58);
            this.selectbg.x = -4;
            this.selectbg.y = -4;
            this.selectbg.parent || addChild(this.selectbg);
         }
         else
         {
            this.selectbg && this.selectbg.parent && removeChild(this.selectbg);
         }
      }
      
      override public function dispose() : void
      {
         CustomToolTipManager.instance.remove(this);
         super.dispose();
         this._petDt = null;
      }
      
      override public function get width() : Number
      {
         return 50;
      }
      
      override public function get height() : Number
      {
         return 50;
      }
   }
}

