package application.view.components
{
   import display.PlayerRole;
   import display.grid.Parallelogram;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.xmlParsers.battle.BattleConfigerXMLManager;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ComboBoxEvent;
   
   public class ChooseRolePanel extends PopUpWindow
   {
      
      public static const NAME:String = "ChooseRolePanel";
      
      private var list:ComboBox;
      
      private var ok:Button;
      
      private var role:PlayerRole;
      
      private var container:UISprite;
      
      public var current:String = "A007";
      
      private var roleType:String;
      
      public function ChooseRolePanel()
      {
         var _loc5_:String = null;
         super(400,300);
         this.addUI();
         var _loc1_:XML = BattleConfigerXMLManager.roleMoedel;
         var _loc2_:uint = uint(_loc1_.children().length());
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = String(_loc1_.children()[_loc4_].@id) + "_stand";
            if(Core.mainView.stage.loaderInfo.applicationDomain.hasDefinition(_loc5_))
            {
               _loc3_.push({
                  "id":String(_loc1_.children()[_loc4_].@id),
                  "label":String(_loc1_.children()[_loc4_].@roleName)
               });
            }
            _loc4_++;
         }
         this.list.bind(_loc3_);
         this.addRole();
      }
      
      private function addUI() : void
      {
         if(!this.ok)
         {
            this.ok = new Button("确定",null,50);
         }
         this.ok.x = 280;
         this.ok.y = 12;
         this.ok.addEventListener(MouseEvent.CLICK,this.handleClick);
         if(!this.ok.parent)
         {
            this.pane.addChild(this.ok);
         }
         if(!this.list)
         {
            this.list = new ComboBox(130,[],"label",10);
         }
         this.list.x = 250;
         this.list.y = 53;
         if(!this.list.parent)
         {
            this.pane.addChild(this.list);
         }
         this.list.addEventListener(ComboBoxEvent.Item_Selected,this.handleListChange);
         if(!this.container)
         {
            this.container = new UISprite();
         }
         this.container.x = 30;
         this.container.y = 10;
         if(!this.container.parent)
         {
            this.pane.addChild(this.container);
         }
      }
      
      protected function handleClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function addRole() : void
      {
         while(this.container.numChildren >= 1)
         {
            this.container.removeChildAt(0);
         }
         var _loc1_:PlayerRole = new PlayerRole(1,"stand",new Parallelogram(new Point(),30,"1"),this.current,10001);
         if(_loc1_.standAnimation.width > 160)
         {
            _loc1_.standAnimation.resizeAnimation(160,_loc1_.standAnimation.height * (160 / _loc1_.standAnimation.width));
         }
         if(_loc1_.standAnimation.height > 210)
         {
            _loc1_.standAnimation.resizeAnimation(_loc1_.standAnimation.width * (210 / _loc1_.standAnimation.height),210);
         }
         this.container.addChild(_loc1_);
         _loc1_.x = 100;
         _loc1_.y = 200;
      }
      
      protected function handleListChange(param1:Event) : void
      {
         var _loc2_:String = String(this.list.selectedData.id);
         this.current = _loc2_;
         this.addRole();
      }
      
      private function removeUI() : void
      {
      }
      
      private function refreshRole() : void
      {
         this.role = new PlayerRole(1,"stand",null,this.roleType,10001);
         this.addChild(this.role);
      }
   }
}

