package game.modules.worldboss.mediator
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.modules.worldboss.data.BossInfo;
   import game.modules.worldboss.view.WorldBossRewardPane;
   import game.modules.worldboss.view.com.ItemInfo;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   
   public class WorldBossRewardPaneMediator extends Mediator
   {
      
      public static var Name:String = "WorldBossRewardPaneMediator";
      
      private var rewardlist:Array;
      
      public function WorldBossRewardPaneMediator(param1:String = null, param2:Object = null)
      {
         super(Name,param2);
         this.getView().button.addEventListener(MouseEvent.CLICK,this.mouseClickClose);
         this.getView().showHander = this.showHandler;
         this.rewardlist = [];
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc3_:String = null;
         this.getView().lblname.htmlText = StringUtil.substitute(Globalization.getString("Gl.128"),BossInfo.ins().bossName);
         this.getView().lbljisha.text = BossInfo.ins().bossName;
         var _loc2_:int = int(param1.attack_hp);
         this.getView().lbl7.text = param1.is_killed ? Globalization.getString("Gl.129") : Globalization.getString("Gl.130");
         this.getView().lblsum.text = _loc2_ + "  (" + BossInfo.ins().getproportion(_loc2_) + "%)";
         _loc3_ = StringUtil.substitute(Globalization.getString("Gl.131"),param1.order);
         this.getView().lblrank.text = _loc3_;
         this.getView().lblrewardshanghai.visible = false;
         this.clear();
         var _loc4_:Array = this.getRewardList(param1.reward);
         this.addReward(_loc4_,this.getView().lblrewardshanghai.x,this.getView().lblrewardshanghai.y);
         if(param1.is_killed)
         {
            this.getView().showFull();
            _loc4_ = this.getRewardList(param1.killer_reward);
            this.addReward(_loc4_,this.getView().lblrewardjisha.x,this.getView().lblrewardjisha.y);
         }
         else
         {
            this.getView().showSmall();
         }
         this.getView().lblrewardjisha.visible = false;
      }
      
      private function clear() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.rewardlist.length)
         {
            _loc2_ = this.rewardlist[_loc1_] as DisplayObject;
            _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
            _loc1_++;
         }
         this.rewardlist.length = 0;
      }
      
      private function addReward(param1:Array, param2:int, param3:int) : void
      {
         var _loc5_:DisplayObject = null;
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = param1[_loc4_];
            this.getView().addChild(_loc5_);
            _loc5_.x = _loc4_ % 3 * 80 + param2;
            _loc5_.y = int(_loc4_ / 3) * 22 + param3;
            _loc4_++;
         }
      }
      
      private function getRewardList(param1:Object) : Array
      {
         var _loc3_:Label = null;
         var _loc4_:String = null;
         var _loc5_:Object = null;
         var _loc6_:ItemInfo = null;
         var _loc2_:Array = [];
         if(param1.belly)
         {
            _loc4_ = StringUtil.substitute(Globalization.getString("Gl.132"),param1.belly);
            _loc3_ = new Label(_loc4_,TextFormatLib.format_0xFFED89_12px);
            _loc2_.push(_loc3_);
         }
         if(param1.prestige)
         {
            _loc4_ = StringUtil.substitute(Globalization.getString("Gl.133"),param1.prestige);
            _loc3_ = new Label(_loc4_,TextFormatLib.format_0xFFED89_12px);
            _loc2_.push(_loc3_);
         }
         if(param1.experience)
         {
            _loc4_ = StringUtil.substitute(Globalization.getString("Gl.134"),param1.experience);
            _loc3_ = new Label(_loc4_,TextFormatLib.format_0xFFED89_12px);
            _loc2_.push(_loc3_);
         }
         if(param1.gold)
         {
            _loc4_ = StringUtil.substitute(Globalization.getString("Gl.135"),param1.gold);
            _loc3_ = new Label(_loc4_,TextFormatLib.format_0xFFED89_12px);
            _loc2_.push(_loc3_);
         }
         for(_loc5_ in param1.items)
         {
            _loc6_ = new ItemInfo(_loc5_,param1.items[_loc5_]);
            _loc2_.push(_loc6_);
         }
         return _loc2_;
      }
      
      private function mouseClickClose(param1:MouseEvent) : void
      {
         this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_WorldBossReward,ModuleParams.act_Close));
      }
      
      public function getView() : WorldBossRewardPane
      {
         return this.getViewComponent() as WorldBossRewardPane;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         switch(0)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
   }
}

