package bloodwar.compent
{
   import bloodwar.event.BloodWarEvent;
   import bloodwar.proxy.BloodWarProxy;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BloodWarSelectItem extends UISprite
   {
      
      private static const langArr:Array = [Globalization.getString("bloodwar.26"),Globalization.getString("bloodwar.27"),Globalization.getString("bloodwar.28")];
      
      private var iconParent:Sprite;
      
      private var levelLabel:Button;
      
      private var index:int;
      
      private var icon:String;
      
      private var iconBg:UISkin;
      
      private var starIcon:UISkin;
      
      private var starNum:Label;
      
      public function BloodWarSelectItem()
      {
         super();
         addChild(this.iconBg = UIManager.getUISkin("formation_bg"));
         this.iconBg.setSize(70,70);
         this.iconBg.x = 0;
         this.iconBg.y = 0;
         addChild(this.iconParent = new Sprite());
         this.iconParent.x = this.iconBg.x;
         this.iconParent.y = this.iconBg.y;
         addChild(this.starIcon = UIManager.getUISkin("BloodWarIcon10"));
         this.starIcon.x = this.iconBg.x + 3;
         this.starIcon.y = this.iconBg.y + 70;
         addChild(this.starNum = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.starNum.x = this.iconBg.x + 30;
         this.starNum.y = this.starIcon.y + 3;
         addChild(this.levelLabel = new Button("",null,60));
         this.levelLabel.x = 8;
         this.levelLabel.y = 100;
         this.levelLabel.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.dispatchEvent(new BloodWarEvent(BloodWarEvent.BLOOD_SELECT_ITEM_CLICK,this.index,true));
      }
      
      public function setData(param1:int, param2:String, param3:int) : void
      {
         var _loc4_:BloodWarProxy = AppFacade.instance.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         this.index = param1;
         this.icon = param2;
         this.levelLabel.text = langArr[param1];
         while(this.iconParent.numChildren != 0)
         {
            this.iconParent.removeChildAt(0);
         }
         var _loc5_:Icon = new Icon();
         _loc5_.setData(param2);
         this.iconParent.addChild(_loc5_);
         this.starNum.text = StringUtil.substitute("×{0}",param3);
         var _loc6_:Boolean = Boolean(_loc4_.userDic[MainData.getInstance().userData.uid].leader);
         if(!_loc6_)
         {
            this.levelLabel.mouseChildren = this.levelLabel.mouseEnabled = false;
            this.levelLabel.filters = [FilterLib.enbaleFilter];
         }
      }
   }
}

