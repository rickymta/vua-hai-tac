package MVC.controler
{
   import control.baseAction.WarActionForShowSkillName;
   import manager.SourceManagerOfTW;
   import modelOfTW.ADT.ShowWordsPara;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShowWordCommand extends SimpleCommand
   {
      
      public function ShowWordCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:WarActionForShowSkillName = null;
         var _loc2_:ShowWordsPara = param1.getBody() as ShowWordsPara;
         if(_loc2_ != null)
         {
            _loc3_ = new WarActionForShowSkillName();
            _loc3_._frame = 90;
            _loc3_.container = SourceManagerOfTW.instance.toplayer;
            _loc3_.text = _loc2_.txt;
            _loc3_._start = _loc2_.position;
            _loc3_.speaker = _loc2_.speaker;
            _loc3_.start();
            return;
         }
         throw new Error("::bug id : 2012-3-28 20:20:12");
      }
   }
}

