package WorldResSignup.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class SignupList extends Sprite
   {
      
      public static const ITEM_COUNT:uint = 10;
      
      private var ctrlSignupItemRefArr:Array = null;
      
      public var mcOverBg:UISkin = null;
      
      public var mcInBg:UISkin = null;
      
      public function SignupList()
      {
         super();
         this.mcOverBg = UIManager.getUISkin("select_mask_light");
         this.mcOverBg.width = 381;
         this.mcOverBg.height = 18;
         this.mcOverBg.y = -3;
         this.mcOverBg.visible = false;
         addChild(this.mcOverBg);
         this.mcInBg = UIManager.getUISkin("select_mask");
         this.mcInBg.width = 381;
         this.mcInBg.height = 18;
         this.mcInBg.y = -3;
         this.mcInBg.visible = false;
         addChild(this.mcInBg);
         this.initItems();
      }
      
      public function setSignupInfos(param1:Array, param2:uint) : void
      {
         this.hideAllItems();
         this.mcInBg.visible = false;
         var _loc3_:uint = (param2 - 1) * ITEM_COUNT;
         var _loc4_:CtrlSignupItem = null;
         var _loc5_:Object = null;
         var _loc6_:uint = _loc3_ + ITEM_COUNT <= param1.length ? ITEM_COUNT : uint(param1.length - _loc3_);
         var _loc7_:uint = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_ = this.ctrlSignupItemRefArr[_loc7_];
            _loc4_.visible = true;
            _loc5_ = param1[_loc3_ + _loc7_];
            _loc4_.lblRank.text = (_loc7_ + 1).toString();
            _loc4_.lblLevel.text = _loc5_.guild_level.toString();
            _loc4_.lblOffer.text = _loc5_.guild_week_contribution.toString();
            _loc4_.lblName.text = _loc5_.guild_name;
            if(_loc5_.guild_id == MainData.getInstance().userData.guild_id)
            {
               this.mcInBg.visible = true;
               this.mcInBg.x = _loc4_.x;
               this.mcInBg.y = _loc4_.y;
            }
            _loc7_++;
         }
      }
      
      private function initItems() : void
      {
         var _loc2_:uint = 0;
         this.ctrlSignupItemRefArr = new Array();
         var _loc1_:CtrlSignupItem = null;
         while(_loc2_ < ITEM_COUNT)
         {
            _loc1_ = new CtrlSignupItem();
            _loc1_.x = 0;
            _loc1_.y = (_loc1_.height + 6) * _loc2_;
            _loc1_.visible = false;
            _loc1_.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
            _loc1_.addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
            addChild(_loc1_);
            this.ctrlSignupItemRefArr.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         var _loc2_:CtrlSignupItem = param1.target as CtrlSignupItem;
         this.mcOverBg.x = _loc2_.x;
         this.mcOverBg.y = _loc2_.y;
         this.mcOverBg.visible = true;
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         this.mcOverBg.visible = false;
      }
      
      private function hideAllItems() : void
      {
         var _loc1_:CtrlSignupItem = null;
         for each(_loc1_ in this.ctrlSignupItemRefArr)
         {
            _loc1_.visible = false;
         }
      }
   }
}

