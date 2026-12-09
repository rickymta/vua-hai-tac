package application.view.components
{
   import flash.events.MouseEvent;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SkillPannel extends PopUpWindow
   {
      
      private var putong:CheckBox;
      
      private var random:CheckBox;
      
      private var button:Button;
      
      public function SkillPannel(param1:Array = null)
      {
         super(400,300);
         this.allowDrag = false;
         this.putong = new CheckBox("普通物理攻击");
         this.random = new CheckBox("对敌方随机一人进行物理攻击");
         this.addChild(this.putong);
         this.addChild(this.random);
         if(param1.indexOf(1) >= 0)
         {
            this.putong.isCheck = true;
         }
         if(param1.indexOf(7) >= 0)
         {
            this.random.isCheck = true;
         }
         this.putong.x = (this.width - this.putong.width) / 2;
         this.putong.y = this.height - this.putong.height - 150;
         this.random.x = this.putong.x;
         this.random.y = this.height - this.random.height - 130;
         this.button = new Button(Globalization.getString("Globalization.37"),null,100);
         this.addChild(this.button);
         this.button.x = (this.width - this.button.width) / 2;
         this.button.y = this.height - this.button.height - 50;
         this.button.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      public function get skillList() : Array
      {
         var _loc1_:Array = [];
         if(this.putong.isCheck)
         {
            _loc1_.push(1);
         }
         if(this.random.isCheck)
         {
            _loc1_.push(7);
         }
         return _loc1_;
      }
   }
}

