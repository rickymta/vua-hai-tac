package game.modules.PackPassWordLock
{
   import game.data.BindableData;
   import game.net.NetConst;
   
   public class PackPassWordLockData extends BindableData
   {
      
      private var _passWord:String = "";
      
      private var _encryptedAnswers:String = "";
      
      private var _questionErrorNum:int = 0;
      
      private var _passWordErrorNum:int = 0;
      
      private var _questionIndex:int = 0;
      
      private var _state:int = 0;
      
      public function PackPassWordLockData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_PROPERTYLOCK_GETSTATUS;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this.passWordErrorNum = param1.failures_password;
         this.questionErrorNum = param1.failures_question;
         this.state = param1.status;
         this.questionIndex = param1.question_num;
      }
      
      public function get passWord() : String
      {
         return this._passWord;
      }
      
      public function set passWord(param1:String) : void
      {
         this._passWord = param1;
      }
      
      public function get encryptedAnswers() : String
      {
         return this._encryptedAnswers;
      }
      
      public function set encryptedAnswers(param1:String) : void
      {
         this._encryptedAnswers = param1;
      }
      
      public function get questionIndex() : int
      {
         return this._questionIndex;
      }
      
      public function set questionIndex(param1:int) : void
      {
         this._questionIndex = param1;
      }
      
      public function get state() : int
      {
         return this._state;
      }
      
      public function set state(param1:int) : void
      {
         this._state = param1;
      }
      
      public function get questionErrorNum() : int
      {
         return this._questionErrorNum;
      }
      
      public function set questionErrorNum(param1:int) : void
      {
         this._questionErrorNum = param1;
      }
      
      public function get passWordErrorNum() : int
      {
         return this._passWordErrorNum;
      }
      
      public function set passWordErrorNum(param1:int) : void
      {
         this._passWordErrorNum = param1;
      }
   }
}

