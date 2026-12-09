package application.view.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   
   public class RageSkill extends PopUpWindow
   {
      
      private var skill:Array = ["治疗","铁壁","铁壁状态","横排攻击","固定范围攻击中毒"];
      
      private var checkList:Array = [];
      
      private var checkIndex:RadioButton;
      
      private var button:Button;
      
      public function RageSkill(param1:int = -1)
      {
         var _loc4_:CheckBox = null;
         var _loc5_:RadioButton = null;
         super(400,300);
         var _loc2_:Label = new Label("选择怒气技能(多选一)");
         this.addChild(_loc2_);
         _loc2_.x = 40;
         _loc2_.y = 50;
         var _loc3_:uint = 0;
         while(_loc3_ < this.skill.length)
         {
            if(this.skill[_loc3_] != null && this.skill[_loc3_] != "")
            {
               _loc4_ = new CheckBox(this.skill[_loc3_]);
               _loc5_ = new RadioButton(this.skill[_loc3_]);
               this.addChild(_loc5_);
               _loc5_.gpName = "g1";
               _loc5_.x = 80;
               _loc5_.y = 80 + _loc3_ * _loc4_.height;
               _loc5_.addEventListener(ButtonEvent.Button_turnOn,this.onTurnOn);
               this.checkList.push(_loc5_);
               if(_loc3_ == param1)
               {
                  _loc5_.isCheck = true;
                  this.checkIndex = _loc5_;
               }
            }
            _loc3_++;
         }
         this.button = new Button("确定",null,100);
         this.addChild(this.button);
         this.button.x = (this.width - this.button.width) / 2;
         this.button.y = this.height - this.button.height - 50;
         this.button.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      protected function onTurnOn(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         if(Boolean(this.checkIndex) && this.checkIndex != param1.target)
         {
            this.checkIndex.isCheck = false;
            this.checkIndex = param1.target as RadioButton;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc3_:RadioButton = null;
         param1.stopImmediatePropagation();
         this.button.removeEventListener(MouseEvent.CLICK,this.onClick);
         var _loc2_:uint = 0;
         while(_loc2_ < this.checkList.length)
         {
            _loc3_ = this.checkList[_loc2_];
            _loc3_.removeEventListener(ButtonEvent.Button_turnOn,this.onTurnOn);
            _loc2_++;
         }
         this.close();
      }
      
      public function get selectIndex() : uint
      {
         var _loc1_:int = 0;
         var _loc2_:uint = 0;
         var _loc3_:RadioButton = null;
         if(this.checkIndex)
         {
            _loc1_ = 0;
            _loc2_ = 0;
            while(_loc2_ < this.checkList.length)
            {
               _loc3_ = this.checkList[_loc2_];
               if(_loc3_.isCheck)
               {
                  return _loc2_;
               }
               _loc2_++;
            }
         }
         return 0;
      }
   }
}

